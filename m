From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Tue, 05 May 2020 17:50:54 +0000
Message-ID: <66856.rc420296569@nixpkgs.nixlore.dev>
In-Reply-To: <66856.r406020984@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev> <66856.r406020984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#discussion_r420296569
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -64,30 +62,22 @@ stdenv.mkDerivation {
> [...]
> -    '' + stdenv.lib.optionalString (systemd != null) ''
> -      # Systemd stuff
> -      mkdir -p $out/etc/systemd/system $out/lib/systemd/system-generators
> -      cp scripts/blk_availability_systemd_red_hat.service $out/etc/systemd/system
> -      cp scripts/lvm2_activation_generator_systemd_red_hat $out/lib/systemd/system-generators
> -    '';
> +  installTargets = [ "install" ]
> +                   ++ stdenv.lib.optionals (udev != null) [ "install_systemd_generators" "install_systemd_units" "install_tmpfiles_configuration"];

This line deserves a break ;)
