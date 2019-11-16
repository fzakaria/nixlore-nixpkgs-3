From: "KennethJ-USC" <KennethJ-USC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Krita crashes when using Wacom stylus in drawing area (similiar to #54470)
Date: Sat, 16 Nov 2019 00:41:16 +0000
Message-ID: <73477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73477
X-GitHub-Login: KennethJ-USC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll start out by noting that this is extremely similar to #54470. 

**Krita crashes immediately after pen hovers over drawing area in any context.**

#### Hardware:
- Lenovo Thinkpad X230t
- Intel Core i5-3320M @ 2.60GHz

#### Software:
- Lubuntu 19.04
- **WM: i3**
```
$ i3 --version
i3 version 4.16.1 (2019-01-27) © 2009 Michael Stapelberg and contributors
```

```
$ xinput list
⎡ Virtual core pointer                    	id=2	[master pointer  (3)]
⎜   ↳ Virtual core XTEST pointer              	id=4	[slave  pointer  (2)]
⎜   ↳ SynPS/2 Synaptics TouchPad              	id=13	[slave  pointer  (2)]
⎜   ↳ TPPS/2 IBM TrackPoint                   	id=14	[slave  pointer  (2)]
⎜   ↳ Wacom ISDv4 E6 Pen stylus               	id=10	[slave  pointer  (2)]
⎜   ↳ Wacom ISDv4 E6 Pen eraser               	id=16	[slave  pointer  (2)]
⎜   ↳ Wacom ISDv4 E6 Finger touch             	id=11	[slave  pointer  (2)]
⎣ Virtual core keyboard                   	id=3	[master keyboard (2)]
    ↳ Virtual core XTEST keyboard             	id=5	[slave  keyboard (3)]
    ↳ Power Button                            	id=6	[slave  keyboard (3)]
    ↳ Video Bus                               	id=7	[slave  keyboard (3)]
    ↳ Sleep Button                            	id=8	[slave  keyboard (3)]
    ↳ AT Translated Set 2 keyboard            	id=12	[slave  keyboard (3)]
    ↳ ThinkPad Extra Buttons                  	id=15	[slave  keyboard (3)]
    ↳ Integrated Camera: Integrated C         	id=9	[slave  keyboard (3)]
```

**To Reproduce**
Steps to reproduce the behavior:
1. Open Krita
2. Create new file (any template)
3. Hover stylus over drawing area -> Krita crashes w/ error:

```
free(): double free detected in tcache 2
Aborted (core dumped)
```
**Additional context**
```
$ xsetwacom --list devices
Wacom ISDv4 E6 Pen stylus       	id: 10	type: STYLUS    
Wacom ISDv4 E6 Pen eraser       	id: 16	type: ERASER    
Wacom ISDv4 E6 Finger touch     	id: 11	type: TOUCH   
```

```
$ krita --version
krita 4.1.7.101
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73477
