From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slirp4netns: 0.3.0 -> 0.4.2
Date: Sat, 09 Nov 2019 16:45:53 +0000
Message-ID: <67692.rc344452160@nixpkgs.nixlore.dev>
In-Reply-To: <67692.patch.f94d457e5cd8@nixpkgs.nixlore.dev>
References: <67692@nixpkgs.nixlore.dev> <67692.patch.f94d457e5cd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67692#discussion_r344452160
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slirp4netns/default.nix b/pkgs/tools/networking/slirp4netns/default.nix
> @@ -1,27 +1,27 @@
> -{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, glib }:
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, glib, libcap, libseccomp }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "slirp4netns";
> -  version = "0.3.0";
> +  name = "slirp4netns-${version}";

Any reason to use `name` in place of `pname`?

(`name` is defined by `mkDerivation` as `${pname}-${version}`)
