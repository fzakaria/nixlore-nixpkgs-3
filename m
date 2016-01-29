From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fontconfig service: disable when xserver is disabled too
Date: Fri, 29 Jan 2016 16:35:10 +0000
Message-ID: <12672.c176852012@nixpkgs.nixlore.dev>
In-Reply-To: <12672@nixpkgs.nixlore.dev>
References: <12672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12672#issuecomment-176852012
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, we should probably consider reducing the number of default fonts, which has become quite bloated:

```
    fonts.fonts =
      [ pkgs.xorg.fontbhttf
        pkgs.xorg.fontbhlucidatypewriter100dpi
        pkgs.xorg.fontbhlucidatypewriter75dpi
        pkgs.dejavu_fonts
        pkgs.freefont_ttf
        pkgs.liberation_ttf
        pkgs.xorg.fontbh100dpi
        pkgs.xorg.fontmiscmisc
        pkgs.xorg.fontcursormisc
        pkgs.unifont
      ];
```

Those PCF fonts in `fontbh*` seem pretty obsolete, so we can probably get rid of them. And we probably don't need all four of `dejavu`, `freefont`, `liberation` and `unifont` by default.

(I though I reverted the addition on unifont, but apparently only on the release-15.09 branch.)

We could also consider disabling the 2.10 compatibility in the default config, but that only saves about a megabyte.

I got a size reduction from 930 MiB to 876 MiB BTW.
