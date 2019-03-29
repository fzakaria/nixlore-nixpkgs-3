From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xflux-gui is broken
Date: Fri, 29 Mar 2019 12:55:27 +0000
Message-ID: <29055.c477987410@nixpkgs.nixlore.dev>
In-Reply-To: <29055@nixpkgs.nixlore.dev>
References: <29055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29055#issuecomment-477987410
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) The build appears to be fixed now on `release-19.03` and `master`. However the startup fails with the following error:
```
Failed to contact configuration server; the most common cause is a missing or misconfigured D-Bus session bus daemon. See http://projects.gnome.org/gconf/ for information. (Details -  1: GetIOR failed: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.gnome.GConf was not provided by any .service files)
Critical error. Exiting.
Traceback (most recent call last):
  File "/nix/store/s2q75z6kbs589nnmi58ah4i1nv09wbi8-xflux-gui-1.1.10/bin/...fluxgui-wrapped-wrapped-wrapped", line 22, in <module>
    main()
  File "/nix/store/s2q75z6kbs589nnmi58ah4i1nv09wbi8-xflux-gui-1.1.10/lib/python2.7/site-packages/fluxgui/fluxapp.py", line 213, in main
    try:
  File "/nix/store/s2q75z6kbs589nnmi58ah4i1nv09wbi8-xflux-gui-1.1.10/lib/python2.7/site-packages/fluxgui/fluxapp.py", line 28, in __init__
    print "Critical error. Exiting."
  File "/nix/store/s2q75z6kbs589nnmi58ah4i1nv09wbi8-xflux-gui-1.1.10/lib/python2.7/site-packages/fluxgui/fluxapp.py", line 43, in exit
    try:
AttributeError: 'FluxGUI' object has no attribute 'xflux_controller'
Exception AttributeError: AttributeError("'FluxGUI' object has no attribute 'xflux_controller'",) in <bound method FluxGUI.__del__ of <fluxgui.fluxapp.FluxGUI object at 0x7f3b1bea3810>> ignored
```
I'm not exactly sure how to fix that though.

Tested locally at 3a4ffdd38b56801ce616aa08791121d36769e884 on my desktop (`none`+`i3wm`) and in a `gnome3` VM.
