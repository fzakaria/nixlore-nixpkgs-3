From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dvorak keyboard layout disappeared from NixOS/Xorg
Date: Sat, 22 Jul 2023 03:32:57 +0000
Message-ID: <25526.c1646443655@nixpkgs.nixlore.dev>
In-Reply-To: <25526@nixpkgs.nixlore.dev>
References: <25526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25526#issuecomment-1646443655
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have regressed again

```
The value `dvorak' for keyboard layout is invalid.

Please check the definition in `services.xserver.layout'.

Detailed XKB compiler errors:

    Couldn't find file "symbols/dvorak" in include paths
    1 include paths searched:
        /nix/store/f0p3jc5rlc1lyd5wwgfwgywh6rd5prh6-xkeyboard-config-2.39/etc/X11/xkb
    3 include paths could not be added:
        /homeless-shelter/.config/xkb
        /homeless-shelter/.xkb
        /etc/xkb
    Abandoning symbols file "(unnamed)"
    Failed to compile xkb_symbols
    Failed to compile keymap
```

Not sure when exactly, but it was working as of  `c16abd6c722be95d53eef2bdd62cef5ecabd240a` and is broken in `9ca785644d067445a4aa749902b29ccef61f7476`
