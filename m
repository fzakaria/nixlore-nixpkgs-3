From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Mon, 25 May 2020 07:14:39 +0000
Message-ID: <88669.rc429768319@nixpkgs.nixlore.dev>
In-Reply-To: <88669.rc429671644@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.rc429671644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429768319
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

I'm not sure, I just tested
```
for i in {0..8}; do tput setaf $i ; printf "% 2d" $i ; done
tput bold; for i in {0..8}; do tput setaf $i ; printf "% 2d" $i ; done
```
on the console with `ter-v32n` and `ter-132n` and got 16 colours in both cases. Maybe this doesn't apply anymore, or it depends on drivers?
