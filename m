From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsc-cyberjack: minor cleanups
Date: Fri, 17 Apr 2020 10:28:30 +0000
Message-ID: <84866.rc410135939@nixpkgs.nixlore.dev>
In-Reply-To: <84866.patch.6f8c2afadfa8@nixpkgs.nixlore.dev>
References: <84866@nixpkgs.nixlore.dev> <84866.patch.6f8c2afadfa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84866#discussion_r410135939
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsc-cyberjack/default.nix b/pkgs/tools/security/pcsc-cyberjack/default.nix
> @@ -1,25 +1,26 @@
> -{ stdenv, fetchurl, pkgconfig, libusb1, pcsclite }:
> +{ stdenv, lib, fetchurl, pkgconfig, libusb1, pcsclite }:
>  
>  stdenv.mkDerivation rec {
>    pname = "pcsc-cyberjack";
>    version = "3.99.5_SP12";
>  
>    src = with stdenv.lib; let

Since you already brought `lib` into scope, I think it also makes sense to remove `with stdenv.lib;` everywhere and prefix the corresponding functions with `lib.`.
