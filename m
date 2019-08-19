From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: build with cryptsetup support, add cryptsetup generators
Date: Mon, 19 Aug 2019 07:24:06 +0000
Message-ID: <66856.rc315068640@nixpkgs.nixlore.dev>
In-Reply-To: <66856.rc315062648@nixpkgs.nixlore.dev>
References: <66856@nixpkgs.nixlore.dev> <66856.rc315062648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66856#discussion_r315068640
X-GitHub-Login: flokli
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

No, lvm doesn't shell out to blkid anymore - see the corresponding commit message in 7d75a7a81ce67595072fdeea7b789e22af14a3f0:

> The call to the blkid binary in lvm2's 13-dm-disk.rules file disappeared (so we don't need to patch in blkid anymore). lvm seems to rely on udev's internal blkid functionality.
