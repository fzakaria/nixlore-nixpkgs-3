From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] syncthing: Add discovery/relay servers, improve build
Date: Thu, 15 Feb 2018 07:32:56 +0000
Message-ID: <34831.rc168396324@nixpkgs.nixlore.dev>
In-Reply-To: <34831.patch.7eaf44ecd90d@nixpkgs.nixlore.dev>
References: <34831@nixpkgs.nixlore.dev> <34831.patch.7eaf44ecd90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34831#discussion_r168396324
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/syncthing/default.nix b/pkgs/applications/networking/syncthing/default.nix
> @@ -1,57 +1,115 @@
> -{ stdenv, lib, fetchFromGitHub, go, procps, removeReferencesTo }:
> +{ stdenv, lib, go, procps, removeReferencesTo, fetchFromGitHub }:
>  
> -stdenv.mkDerivation rec {
> -  version = "0.14.44";
> -  name = "syncthing-${version}";
> +let
> +  common = { stname, target, installPhase, patches ? null}:

```patches``` is a list so it should be ```[] ``` instead of ```null```.
