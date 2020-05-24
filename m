From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hidpi: Reasonable defaults for high-density displays
Date: Sun, 24 May 2020 20:41:29 +0000
Message-ID: <88669.rc429673135@nixpkgs.nixlore.dev>
In-Reply-To: <88669.rc429671644@nixpkgs.nixlore.dev>
References: <88669@nixpkgs.nixlore.dev> <88669.rc429671644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88669#discussion_r429673135
X-GitHub-Login: emilazy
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

The `v` font would be ideal for character set coverage, but it looks like it'd reduce the colour functionality of the Linux console even further; [ArchWiki says](https://wiki.archlinux.org/index.php/Linux_console):

> The Linux console uses UTF-8 encoding by default, but because the standard VGA-compatible framebuffer is used, a console font is limited to either a standard 256, or 512 glyphs. If the font has more than 256 glyphs, the number of colours is reduced from 16 to 8.

The console has a maximum limit of 512 glyphs to begin with so unfortunately the amount of coverage we can obtain with one font is fundamentally limited.
