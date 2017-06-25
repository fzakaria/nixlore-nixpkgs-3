From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gdm does not follow the xserver keymap attributes
Date: Sun, 25 Jun 2017 20:14:41 +0000
Message-ID: <14318.c310925438@nixpkgs.nixlore.dev>
In-Reply-To: <14318@nixpkgs.nixlore.dev>
References: <14318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-310925438
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that @adamscott's patch in https://github.com/NixOS/nixpkgs/issues/14318#issuecomment-309250231 fixes the output of `localectl status`. Unfortunately, it does not fix the output of setxkbmap

```
$ setxkbmap -query -verbose 10
Setting verbose level to 10
locale is C
Trying to load rules file ./rules/evdev...
Trying to load rules file /nix/store/b4kbwp332jfr8f1169xdn7h9nh7n3px5-setxkbmap-1.3.1/share/X11/xkb/rules/evdev...
Success.
Applied rules from evdev:
rules:      evdev
model:      pc104
layout:     us,us
variant:    ,
Trying to build keymap using the following components:
keycodes:   evdev+aliases(qwerty)
types:      complete
compat:     complete
symbols:    pc+us+us:2+inet(evdev)
geometry:   pc(pc104)
rules:      evdev
model:      pc104
layout:     us,us
variant:    ,

$ localectl status
   System Locale: LANG=en_US.UTF-8
       VC Keymap: emacs2
      X11 Layout: us
       X11 Model: pc104
     X11 Options: ctrl:nocaps
```

And capslock is not mapped to control in Gnome.
