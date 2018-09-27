From: "gamb" <gamb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trackpoint stops working sporadically on Lenovo X1 Carbon
Date: Thu, 27 Sep 2018 22:56:11 +0000
Message-ID: <19022.c425268068@nixpkgs.nixlore.dev>
In-Reply-To: <19022@nixpkgs.nixlore.dev>
References: <19022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19022#issuecomment-425268068
X-GitHub-Login: gamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting similar behavior on X1 (6th gen). NixOS: 18.03.133245.d16a7abceb7 (Impala).

Rebooted using the configs suggested by @DamienCassou. Trackpad and pointer now work _eventually_. Initially they are unresponsive, then after some time one or both work.

dmesg output:
```
[   52.232061] psmouse serio2: Failed to enable mouse on synaptics-pt/serio0
[   58.165576] psmouse serio1: TouchPad at isa0060/serio1/input0 lost sync at byte 1
[   58.166731] psmouse serio1: TouchPad at isa0060/serio1/input0 lost sync at byte 1
[   58.167938] psmouse serio1: TouchPad at isa0060/serio1/input0 lost sync at byte 1
[   58.176006] psmouse serio1: TouchPad at isa0060/serio1/input0 lost sync at byte 1
[   58.177190] psmouse serio1: TouchPad at isa0060/serio1/input0 lost sync at byte 1
[   58.177197] psmouse serio1: issuing reconnect request
[   59.058548] psmouse serio1: synaptics: queried max coordinates: x [..5678], y [..4758]
[   59.103195] psmouse serio1: synaptics: queried min coordinates: x [1266..], y [1094..]
[   60.800149] psmouse serio2: trackpoint: Elan TrackPoint firmware: 0x06, buttons: 3/3
[   61.512262] input: TPPS/2 Elan TrackPoint as /devices/platform/i8042/serio1/serio2/input/input22
[   61.784044] psmouse serio2: Failed to enable mouse on synaptics-pt/serio0
```
