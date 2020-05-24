From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Sun, 24 May 2020 20:23:11 +0000
Message-ID: <88669.rc429671644@nixpkgs.nixlore.dev>
In-Reply-To: <88669.patch.2fb5a9999f22@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.patch.2fb5a9999f22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429671644
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/hidpi.nix b/nixos/modules/hardware/video/hidpi.nix
> @@ -0,0 +1,16 @@
> +{ lib, pkgs, config, ...}:
> +with lib;
> +
> +{
> +  options.hardware.video.hidpi.enable = mkEnableOption "Font/DPI configuration optimized for HiDPI displays";
> +
> +  config = mkIf config.hardware.video.hidpi.enable {
> +    console.font = lib.mkDefault "${pkgs.terminus_font}/share/consolefonts/ter-i32n.psf.gz";

After finally reading terminus's readme, I've discovered we probably want `ter-v32n.psf.gz` for maximum character coverage:

```

2.4. Legend.

names   mappings                covered codepage(s)

ter-1*  iso01, iso15, cp1252    ISO8859-1, ISO8859-15, Windows-1252
ter-2*  iso02, cp1250           ISO8859-2, Windows-1250
ter-7*  iso07, cp1253           ISO8859-7, Windows-1253
ter-9*  iso09, cp1254           ISO8859-9, Windows-1254
ter-c*  cp1251, iso05           Windows-1251, ISO8859-5
ter-d*  iso13, cp1257           ISO8859-13, Windows-1257
ter-g*  iso16                   ISO8859-16
ter-h*  cp1255, iso08           Windows-1258, ISO8859-8
ter-i*  cp437                   IBM-437
ter-k*  koi8r                   KOI8-R
ter-m*  mik                     Bulgarian-MIK
ter-p*  pt154                   Paratype-PT154
ter-u*  koi8u                   KOI8-U

ter-v*  all mappings / code pages listed above and many others, about 110
        language sets, 8 or 16 foreground colors depending on the kernel and
        console driver versions

names   weight

ter-*n  normal
ter-*b  bold
ter-*v  CRT VGA bold
```
