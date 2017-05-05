From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dvorak keyboard layout disappeared from NixOS/Xorg
Date: Fri, 05 May 2017 07:15:27 +0000
Message-ID: <25526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25526
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have configured my keyboard layout via

    services.xserver.layout = "dvorak";

in `configuration.nix` for ages, but todays `nixos-rebuild` complained that this layout no longer exists:

~~~
building path(s) ‘/nix/store/p4na6ps7zd3agf8hc4rrl55h94msdh44-xkb-layouts-exist’

Some of the selected keyboard layouts do not exist:

  dvorak

Set services.xserver.layout to the name of an existing keyboard
layout (check /nix/store/dvxdqdsg8z9mfppam4drvhxpgy1vk8ir-xkeyboard-config-2.20/etc/X11/xkb/symbols for options).

builder for ‘/nix/store/5n01hrkp2hfb5mm1r5jmmn1j37fp86n2-xkb-layouts-exist.drv’ failed with exit code 255
~~~~

Alas, `/nix/store/dvxdqdsg8z9mfppam4drvhxpgy1vk8ir-xkeyboard-config-2.20/etc/X11/xkb/symbols` does not offer anything like "dvorak", so I now wonder what happened to this layout, why it is no longer available, and what I can do to get it back?

P.S.: I was trying to build nixos-unstable at c5badb123a.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25526
