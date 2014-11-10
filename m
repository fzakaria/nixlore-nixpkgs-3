From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow custom hwdb.d entries
Date: Mon, 10 Nov 2014 17:59:39 +0000
Message-ID: <4924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4924
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a go at implementing this but haven't succeeded yet.

I have a keyboard with a scroll wheel thingo in it. The Internet tells me that I should add a `/etc/udev/hwdb.d/70-local.hwdb` entry containing the following:

```
# Microsoft Natural Ergonomic Keyboard 4000
keyboard:usb:v045Ep00DB*
 KEYBOARD_KEY_c022d=pageup
 KEYBOARD_KEY_c022e=pagedown
```

Looks like udev allows adding custom rules.d entries but the hwdb.d directory is special: its contents get compiled to a hwdb.bin file which is special in NixOS since it gets put in /var/lib/udev/hwdb.bin instead of /etc/udev/hwdb.bin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4924
