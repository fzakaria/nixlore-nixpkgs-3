From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Mon, 19 Aug 2019 08:47:05 +0000
Message-ID: <66856.rc315099306@nixpkgs.nixlore.dev>
In-Reply-To: <66856.rc315062648@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev> <66856.rc315062648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#discussion_r315099306
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -65,30 +64,26 @@ stdenv.mkDerivation {
> [...]
>  
>    # Install systemd stuff.
> -  #installTargets = "install install_systemd_generators install_systemd_units install_tmpfiles_configuration";
> -
> -  postInstall =
> -    ''
> -      substituteInPlace $out/lib/udev/rules.d/13-dm-disk.rules \
> -        --replace $out/sbin/blkid ${utillinux}/sbin/blkid

Ah, I see, thanks.
