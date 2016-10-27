From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Server no longer starts up
Date: Thu, 27 Oct 2016 18:51:00 +0000
Message-ID: <19930.c256735223@nixpkgs.nixlore.dev>
In-Reply-To: <19930@nixpkgs.nixlore.dev>
References: <19930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19930#issuecomment-256735223
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I did some digging.
I set `xserver.displayManager.xserverArgs = [ "-logfile" "/var/log/X.log" ];`

The log prints this:

```
[    16.040] (II) GLX: Initialized DRI2 GL provider for screen 0
[    16.043] (II) intel(0): switch to mode 1920x1080@60.0 on eDP1 using pipe 0, position (0, 0), rotation normal, reflection none
[    16.052] (II) intel(0): Setting screen physical size to 508 x 285
[    16.076] (EE) XKB: Couldn't open rules file /nix/store/3am4s2bcm1h44cf30ysqq3jniryy4rxl-xorg-server-1.18.4/share/X11/xkb/rules/evdev
[    16.076] (EE) XKB: Failed to load keymap. Loading default keymap instead.
[    16.076] (EE) XKB: Couldn't open rules file /nix/store/3am4s2bcm1h44cf30ysqq3jniryy4rxl-xorg-server-1.18.4/share/X11/xkb/rules/evdev
[    16.076] XKB: Failed to compile keymap
[    16.076] Keyboard initialization failed. This could be a missing or incorrect setup of xkeyboard-config.
[    16.076] (EE) 
Fatal server error:
[    16.076] (EE) Failed to activate core devices.(EE) 
[    16.076] (EE) 
Please consult the The X.Org Foundation support 
         at http://wiki.x.org
 for help. 
[    16.076] (EE) Please also check the log file at "/var/log/X.log" for additional information.
[    16.076] (EE) 
[    16.076] (II) AIGLX: Suspending AIGLX clients for VT switch
[    16.156] (EE) Server terminated with error (1). Closing log file.
```
