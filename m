From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should be able to use libinput as alternative to evdev
Date: Thu, 19 Oct 2017 15:57:53 +0000
Message-ID: <17841.c337953982@nixpkgs.nixlore.dev>
In-Reply-To: <17841@nixpkgs.nixlore.dev>
References: <17841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17841#issuecomment-337953982
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just hit this myself while trying to make use of the "Disable While Typing" functionality that disables the touchpad for 1 second upon key-press.

At the moment I have:
```
    xserver = {
      enable = true;
      ...
      libinput = {
          enable = true;
          clickMethod = "clickfinger";
          scrollMethod = "twofinger";
          tapping = true;
          disableWhileTyping = true;
      };
    };
```
And I can confirm that his option is enabled on the touchpad:

```
$ xinput list-props 12
Device 'ETPS/2 Elantech Touchpad':
	Device Enabled (142):	1
        ...
	libinput Disable While Typing Enabled (297):	1
        ...
```

But pressing the keyboard does not disable the touchpad.
This happens because only the touchpad is handled by **libinput**. The keyboard is handled by **evdev**.

If I run:
```
rm /etc/X11/xorg.conf.d/10-evdev.conf
ln -s /nix/store/...-xf86-input-libinput-0.25.1/share/X11/xorg.conf.d/40-libinput.conf /etc/X11/xorg.conf.d/
```
and restart X I get the expected behaviour.
However, in this case the keyboard doesn't seem to recognise all keys, likely due to interference of some other setting in `/etc/X11/xorg.conf`.

Looking at the code, *evdev* is hardcoded at https://github.com/NixOS/nixpkgs/blob/07bc859e9acec3cc6f7a8129e4b05a7584fef209/nixos/modules/services/x11/xserver.nix#L567 
There doesn't seem to be an easy way to override this.

Does anyone have any workarounds?
