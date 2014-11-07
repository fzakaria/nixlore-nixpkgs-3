From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start X11
Date: Fri, 07 Nov 2014 22:22:34 +0000
Message-ID: <4831.c62224259@nixpkgs.nixlore.dev>
In-Reply-To: <4831@nixpkgs.nixlore.dev>
References: <4831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4831#issuecomment-62224259
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@codyopel .xsession-errors is empty. [journalctl -b](http://pastebin.com/bddphcji)
@lethalman [X.0.log](http://pastebin.com/SWeDWsAd)
The strange thing is that I have a non-3D monitor, but it tries to apply 3D.

```
[ 76636.346] (II) NVIDIA(0): Setting mode "CRT-0:nvidia-auto-select"
[ 76636.478] (II) NVIDIA(GPU-0): Display (BenQ V2400Eco (CRT-0)) does not support NVIDIA 3D
[ 76636.478] (II) NVIDIA(GPU-0):     Vision stereo.
```

And it tries to set my external audio card as a keyboard :open_mouth:

```
[ 60458.688] (II) config/udev: Adding input device Audio-gd Audio-gd (/dev/input/event6)
[ 60458.689] (**) Audio-gd Audio-gd: Applying InputClass "evdev keyboard catchall"
[ 60458.689] (**) Audio-gd Audio-gd: Applying InputClass "Keyboard catchall"
[ 60458.689] (II) Using input driver 'evdev' for 'Audio-gd Audio-gd'
[ 60458.689] (**) Audio-gd Audio-gd: always reports core events
[ 60458.689] (**) evdev: Audio-gd Audio-gd: Device: "/dev/input/event6"
[ 60458.689] (--) evdev: Audio-gd Audio-gd: Vendor 0x40d Product 0x3410
[ 60458.689] (--) evdev: Audio-gd Audio-gd: Found keys
[ 60458.689] (II) evdev: Audio-gd Audio-gd: Configuring as keyboard
```

And from journal log we can see, that kernel recognizes my audio card as a keyboard (there is no such detection on the commit that allows me to run my system)

```
Nov 08 01:01:05 nixos kernel: input: Audio-gd Audio-gd as /devices/pci0000:00/0000:00:1d.0/usb4/4-1/4-1.8/4-1.8:1.2/0003:040D:3410.0007/input/input9
```

And indeed we can see that X11 is started, but stopped after

```
Nov 08 01:01:05 nixos systemd[1]: Starting X11 Server...
...
Nov 08 01:01:05 nixos systemd[1]: Started X11 Server.
...
Nov 08 01:01:06 nixos systemd[1]: display-manager.service holdoff time over, scheduling restart.
...
Nov 08 01:01:06 nixos systemd[1]: Stopping X11 Server...
Nov 08 01:01:07 nixos systemd[1]: Starting X11 Server...
Nov 08 01:01:07 nixos systemd[1]: Started X11 Server.
Nov 08 01:01:07 nixos display-manager-start[1918]: /nix/store/f0ksyawpxipf3s1b3pvppxg5yjglzzm2-xsession 'none + xmonad' - none + xmonad
Nov 08 01:01:07 nixos systemd[1]: display-manager.service: main process exited, code=exited, status=1/FAILURE
Nov 08 01:01:07 nixos systemd[1]: Unit display-manager.service entered failed state.
...
```
