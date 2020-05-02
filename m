From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: loginctl attach fails with "Could not attach device: Read-only file system" message
Date: Sat, 02 May 2020 21:15:19 +0000
Message-ID: <86581.c623014123@nixpkgs.nixlore.dev>
In-Reply-To: <86581@nixpkgs.nixlore.dev>
References: <86581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86581#issuecomment-623014123
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse  I tried implementing multiseat old way, without `loginctl`, using separate `xorg.conf` files. Looks like it's no longer possible, If I just start several X servers on different gpus only one is active at the moment (I can switch using ctrl-alt-Fx), moreover, keyboards and mouses all work with currently active server, although I added  `InputDevice` sections with specific `Device` options. 

I tried setting `-seat` option for X, this way servers render pictures simultaneously, but one with nondefault `-seat` can't access input devices.

```
[ 78290.037] (**) Option "CorePointer"
[ 78290.037] (**) mouse-right: always reports core events
[ 78290.037] (**) evdev: mouse-right: Device: "/dev/input/mouse1"
[ 78290.037] (EE) evdev: mouse-right: Unable to query fd: Inappropriate ioctl for device
[ 78290.056] (EE) PreInit returned 2 for "mouse-right"
[ 78290.056] (II) UnloadModule: "evdev"
[ 78290.056] (II) Using input driver 'evdev' for 'keyboard-right'
[ 78290.056] (EE) systemd-logind: failed to take device /dev/input/by-id/usb-SIGMACHIP_USB_Keyboard-event-kbd: Operation not permitted
[ 78290.056] (**) Option "CoreKeyboard"
[ 78290.056] (**) keyboard-right: always reports core events
[ 78290.056] (**) evdev: keyboard-right: Device: "/dev/input/by-id/usb-SIGMACHIP_USB_Keyboard-event-kbd"
[ 78290.072] (--) evdev: keyboard-right: Vendor 0x1c4f Product 0x26
[ 78290.072] (--) evdev: keyboard-right: Found keys
[ 78290.072] (II) evdev: keyboard-right: Configuring as keyboard
[ 78290.072] (II) XINPUT: Adding extended input device "keyboard-right" (type: KEYBOARD, id 6)
```
Here configs I used
https://gist.github.com/akamaus/b406b7e137c0dcbb2a85a007824258b5
