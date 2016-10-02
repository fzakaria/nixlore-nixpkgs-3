From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: workaround CVE-2016-2779
Date: Sun, 02 Oct 2016 21:17:43 +0000
Message-ID: <19175.rc81478204@nixpkgs.nixlore.dev>
In-Reply-To: <19175.patch.ba00ba65eb45@nixpkgs.nixlore.dev>
References: <19175@nixpkgs.nixlore.dev> <19175.patch.ba00ba65eb45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19175#discussion_r81478204
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/util-linux/default.nix b/pkgs/os-specific/linux/util-linux/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, pkgconfig, zlib, ncurses ? null, perl ? null, pam, systemd, minimal ? false }:
> +{ lib, stdenv, fetchurl, pkgconfig, zlib, eject, fetchpatch, autoreconfHook, ncurses ? null, perl ? null, pam, systemd, minimal ? false }:

`eject` isn't needed, right?
