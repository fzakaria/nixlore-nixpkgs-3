From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrayfire-ml: init at 0.1.0
Date: Wed, 23 Oct 2019 19:20:30 +0000
Message-ID: <71513.rc338233003@nixpkgs.nixlore.dev>
In-Reply-To: <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
References: <71513@nixpkgs.nixlore.dev> <71513.patch.7095a53d2c21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71513#discussion_r338233003
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire-ml/default.nix b/pkgs/development/libraries/arrayfire-ml/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchurl, fetchFromGitHub, cmake, pkgconfig, arrayfire }:
> +
> +let
> +  version = "0.1.0";
> +in stdenv.mkDerivation rec {
> +  pname = "arrayfire-ml";
> +  inherit version;

this should be:
```
stdenv.mkDerivation rec {
  pname = "arrayfire-ml";
  version = "0.1.0";
```
