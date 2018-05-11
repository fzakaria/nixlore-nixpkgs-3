From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mixxx: 2.0.0 -> 2.1.0
Date: Fri, 11 May 2018 19:10:20 +0000
Message-ID: <39106.rc187707075@nixpkgs.nixlore.dev>
In-Reply-To: <39106.patch.5a3a794875e7@nixpkgs.nixlore.dev>
References: <39106@nixpkgs.nixlore.dev> <39106.patch.5a3a794875e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39106#discussion_r187707075
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/vamp/default.nix b/pkgs/development/libraries/audio/vamp/default.nix
> @@ -1,28 +1,30 @@
> [...]
> +{ stdenv, fetchFromGitHub, pkgconfig, libsndfile }:
>  
>  rec {
>  
> -  vampSDK = stdenv.mkDerivation {
> -    name = "vamp-sdk-2.5";
> +  vampSDK = stdenv.mkDerivation rec {
> +    name = "vamp-sdk-${version}";

Eval fails because `version` is undefined here (see ofborg checks).
