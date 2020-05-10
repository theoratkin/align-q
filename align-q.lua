-- title:  Align Q
-- author: Theogen Ratkin
-- desc:   Align all planets. Or don't!
-- script: lua

m=math
b=m.abs
r=m.random
p=m.pi*2
x,y=120,68
a={{t=r()*p,r=30,c=2},{t=0,r=52,c=6},{t=r()*p,r=64,c=10}}
e=.03
t=0
function TIC()
	if btnp(5)then
		reset()
	end
	cls()
	circ(x,y,15,3)
	line(170,y,174,y,1)
	for i,o in pairs(a)do
		k=m.cos(o.t)*o.r
		j=m.sin(o.t)*o.r
		if w then
			o.t=a[3].t
		else
			o.t=o.t+(y-o.r)/1000/(i==2 and btn(4)and 2 or 1)
			if i==2 and o.t>=p then t=t+1 end
			o.t=o.t%p
		end
		circb(x,y,o.r,i==2 and 1 or 15)
		circ(x+k,y+j,i+1,o.c)
	end
	if b(a[1].t-a[2].t)<e and b(a[1].t-a[3].t)<e then
		w=1
		line(x+k*2,y+j*2,x-k*2,y-j*2,4)
		print("Success!",2,y)
	end
	print(t,196,y)
end

-- <WAVES>
-- 000:00000000ffffffff00000000ffffffff
-- 001:0123456789abcdeffedcba9876543210
-- 002:0123456789abcdef0123456789abcdef
-- </WAVES>

-- <SFX>
-- 000:000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000304000000000
-- </SFX>

-- <PALETTE>
-- 000:1a1c2c5d275db13e53ef7d57ffcd75a7f07038b76425717929366f3b5dc941a6f673eff7f4f4f494b0c2566c86333c57
-- </PALETTE>

