From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Thu, 16 Apr 2020 12:44:15 +0000
Message-ID: <76653.rc409525378@nixpkgs.nixlore.dev>
In-Reply-To: <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.patch.8ee4c3698c57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r409525378
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/standard-library/default.nix b/pkgs/development/libraries/agda/standard-library/default.nix
> @@ -1,28 +1,26 @@
> -{ stdenv, agda, fetchFromGitHub, ghcWithPackages }:
> +{ stdenv, mkDerivation, fetchFromGitHub, ghcWithPackages }:
>  
> -agda.mkDerivation (self: rec {
> -  version = "1.1";
> -  name = "agda-stdlib-${version}";
> +mkDerivation rec {
> +  pname = "standard-library";

I would have expected this to be called `stdlib`.
