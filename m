From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libX11: adds upstream patch to fix cross-compilation
Date: Sat, 28 Sep 2019 01:07:30 +0000
Message-ID: <69700.rc329289837@nixpkgs.nixlore.dev>
In-Reply-To: <69700.rc329254850@nixpkgs.nixlore.dev>
References: <69700@nixpkgs.nixlore.dev> <69700.rc329254850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69700#discussion_r329289837
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
> @@ -702,13 +702,20 @@ lib.makeScope newScope (self: with self; {
>      meta.platforms = stdenv.lib.platforms.unix;
>    }) {};
>  
> -  libX11 = callPackage ({ stdenv, pkgconfig, fetchurl, xorgproto, libxcb, xtrans }: stdenv.mkDerivation {
> +  libX11 = callPackage ({ stdenv, pkgconfig, fetchurl, fetchpatch, xorgproto, libxcb, xtrans }: stdenv.mkDerivation {

Yes, you're right! I was mildly concerned by the lack of fetchpatch in the file initially.
