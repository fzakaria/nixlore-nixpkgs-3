From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: fix cross
Date: Tue, 23 Jan 2018 00:01:01 +0000
Message-ID: <34180.rc163108360@nixpkgs.nixlore.dev>
In-Reply-To: <34180.patch.f57fc787fd33@nixpkgs.nixlore.dev>
References: <34180@nixpkgs.nixlore.dev> <34180.patch.f57fc787fd33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34180#discussion_r163108360
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/5.2.nix b/pkgs/development/tools/misc/texinfo/5.2.nix
> @@ -1,15 +1,22 @@
> -{ stdenv, fetchurl, ncurses, perl, xz, procps, interactive ? false }:
> +{ stdenv, buildPackages, fetchurl, ncurses, perl, xz, procps, interactive ? false }:
>  
>  with stdenv.lib;
>  
> -stdenv.mkDerivation rec {
> +let
> +  crossCompiling = stdenv.buildPlatform != stdenv.hostPlatform;

I think this is not needed if the stuff below is unconditional?
