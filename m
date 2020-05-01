From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: add uefi support
Date: Fri, 01 May 2020 05:17:39 +0000
Message-ID: <85094.rc418420741@nixpkgs.nixlore.dev>
In-Reply-To: <85094.patch.a09878c20568@nixpkgs.nixlore.dev>
References: <85094@nixpkgs.nixlore.dev> <85094.patch.a09878c20568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85094#discussion_r418420741
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -1,14 +1,15 @@
> -{ stdenv, fetchFromRepoOrCz, fetchurl, nasm, perl, python3, libuuid, mtools, makeWrapper }:
> +{ stdenv, fetchgit, fetchurl, fetchpatch, nasm, perl, python3, libuuid, mtools, makeWrapper }:
>  
>  stdenv.mkDerivation {
>    name = "syslinux-2019-02-07";

Please split this into pname and version.
