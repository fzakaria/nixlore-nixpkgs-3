From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv, binutils: Build cctools targeting macOS on Linux without pointless rebuilds
Date: Wed, 23 May 2018 15:30:58 +0000
Message-ID: <40933.rc190294369@nixpkgs.nixlore.dev>
In-Reply-To: <40933.patch.4ffa8b6125c8@nixpkgs.nixlore.dev>
References: <40933@nixpkgs.nixlore.dev> <40933.patch.4ffa8b6125c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40933#discussion_r190294369
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -19,10 +19,11 @@ in
>  stdenv.mkDerivation rec {
>    name = targetPrefix + basename;
>  
> -  src = fetchurl {
> +  # HACK to ensure that we preserve source from bootstrap binutils to not rebuild LLVM
> +  src = stdenv.__bootPackages.binutils-unwrapped.src or (fetchurl {

This is really gross. Maybe we should just `builtins.fetchurl` everywhere? IMO with `fetchurl`, `builtins.fetchurl`, `fetchurlBoot` and `<nix/fetchurl.nix>`, there are too many ways to fetch in nixpkgs.
