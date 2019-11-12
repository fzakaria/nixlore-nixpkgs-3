From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman: 1.6.2 -> 1.6.3
Date: Tue, 12 Nov 2019 16:56:59 +0000
Message-ID: <73016.rc345325866@nixpkgs.nixlore.dev>
In-Reply-To: <73016.patch.b3b18141c4df@nixpkgs.nixlore.dev>
References: <73016@nixpkgs.nixlore.dev> <73016.patch.b3b18141c4df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73016#discussion_r345325866
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slirp4netns/default.nix b/pkgs/tools/networking/slirp4netns/default.nix
> @@ -1,19 +1,20 @@
> -{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig, glib }:
> +{ stdenv, fetchFromGitHub, autoreconfHook, pkgconfig
> +, glib, libcap, libseccomp }:
>  
>  stdenv.mkDerivation rec {
>    pname = "slirp4netns";
> -  version = "0.3.0";
> +  version = "0.4.2";

I hm as an update already in progress here: https://github.com/NixOS/nixpkgs/pull/67692

Which one do we want to pick?
