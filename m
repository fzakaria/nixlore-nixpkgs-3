From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodi dont react to xbox controller after update to 17.03
Date: Sun, 09 Jul 2017 21:32:34 +0000
Message-ID: <25490.c313963728@nixpkgs.nixlore.dev>
In-Reply-To: <25490@nixpkgs.nixlore.dev>
References: <25490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25490#issuecomment-313963728
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So sorry for the late answer, but it seems to have fixed nothing for me.

I: Bus=0003 Vendor=045e Product=028e Version=0110
N: Name="Microsoft X-Box 360 pad"
P: Phys=
S: Sysfs=/devices/virtual/input/input17
U: Uniq=
H: Handlers=event15 js0 
B: PROP=0
B: EV=b
B: KEY=7cdb000000000000 0 0 0 0
B: ABS=3003f

* /proc/bus/input/devices


[144125.085] (**) evdev: TPPS/2 IBM TrackPoint: Device: "/dev/input/event15"
[144125.086] (II) evdev: TPPS/2 IBM TrackPoint: Configuring as mouse

I changed that line in the Xconfig path:
 MatchDevicePath "/dev/input/event*"
to
 MatchDevicePath "/dev/input/event15"

but apperently on that laptop I just test that cause I dont want to test it on my production htpc the device apperently gets configured / detected as mouse.

so is there a way to prioratise my services.xserver.config over autodetection or the default xserver config in nixos?
