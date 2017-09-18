From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xflux-gui: 2016-09-21 -> 1.1.10
Date: Mon, 18 Sep 2017 00:33:01 +0000
Message-ID: <29015.c330105448@nixpkgs.nixlore.dev>
In-Reply-To: <29015@nixpkgs.nixlore.dev>
References: <29015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29015#issuecomment-330105448
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 yes you'll need gconf and *maybe* dbus to run the fluxgui. Not the full gnome environment, though.

This part:
```
Traceback (most recent call last):
  File "/nix/store/ydagh41zyqadj1idch4vhhn7kqfnyjcm-xflux-gui-1.1.10/bin/...fluxgui-wrapped-wrapped-wrapped", line 22, in <module>
    main()
  File "/nix/store/ydagh41zyqadj1idch4vhhn7kqfnyjcm-xflux-gui-1.1.10/lib/python2.7/site-packages/fluxgui/fluxapp.py", line 213, in main
    try:
  File "/nix/store/ydagh41zyqadj1idch4vhhn7kqfnyjcm-xflux-gui-1.1.10/lib/python2.7/site-packages/fluxgui/fluxapp.py", line 28, in __init__
    print "Critical error. Exiting."
  File "/nix/store/ydagh41zyqadj1idch4vhhn7kqfnyjcm-xflux-gui-1.1.10/lib/python2.7/site-packages/fluxgui/fluxapp.py", line 43, in exit
    try:
AttributeError: 'FluxGUI' object has no attribute 'xflux_controller'
Exception AttributeError: AttributeError("'FluxGUI' object has no attribute 'xflux_controller'",) in <bound method FluxGUI.__del__ of <fluxgui.fluxapp.FluxGUI object at 0x7fde31009990>> ignored
```
is just bad cleanup code in the fluxgui code.
