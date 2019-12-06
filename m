From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plplot: init at 5.15.0
Date: Fri, 06 Dec 2019 19:38:35 +0000
Message-ID: <74989.rc354998213@nixpkgs.nixlore.dev>
In-Reply-To: <74989.rc354987767@nixpkgs.nixlore.dev>
References: <74989@nixpkgs.nixlore.dev> <74989.rc354987767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74989#discussion_r354998213
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/plplot/default.nix b/pkgs/development/libraries/plplot/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchzip, cmake }:
> +
> +stdenv.mkDerivation rec {
> +  pname   = "plplot";
> +  version = "5.15.0";
> +
> +  src = fetchzip {

So you are not sure if the download itself is reproducible? You can't know either way, since the download is cached in the store anyway. You _can_ be somewhat sure if you'll garbage collect your /nix/store and then change to `fetchurl` and then retest the build - in order to avoid cache use because of the hash staying the same.
