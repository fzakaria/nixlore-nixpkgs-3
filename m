From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: add uefi support
Date: Sat, 02 May 2020 15:22:47 +0000
Message-ID: <85094.rc418970900@nixpkgs.nixlore.dev>
In-Reply-To: <85094.rc418938336@nixpkgs.nixlore.dev>
References: <85094@nixpkgs.nixlore.dev> <85094.rc418938336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85094#discussion_r418970900
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -1,14 +1,16 @@
> -{ stdenv, fetchFromRepoOrCz, fetchurl, nasm, perl, python3, libuuid, mtools, makeWrapper }:
> +{ stdenv, fetchgit, fetchurl, fetchpatch, nasm, perl, python3, libuuid, mtools, makeWrapper }:
>  
>  stdenv.mkDerivation {
> -  name = "syslinux-2019-02-07";
> +  pname = "syslinux";
> +  version = "2019-02-07";

Should I maybe put these changes in a separate commit?

I agree that we might want to make these changes, while we're at it, but they seem pretty unrelated to the UEFI stuff.
