From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptopp: 5.6.5 -> 8.2.0
Date: Tue, 29 Oct 2019 06:52:56 +0000
Message-ID: <72199.rc339914151@nixpkgs.nixlore.dev>
In-Reply-To: <72199.rc339816601@nixpkgs.nixlore.dev>
References: <72199@nixpkgs.nixlore.dev> <72199.rc339816601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72199#discussion_r339914151
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/crypto++/default.nix b/pkgs/development/libraries/crypto++/default.nix
> @@ -1,49 +1,37 @@
> [...]
> +{ stdenv, fetchFromGitHub }:
>  
>  stdenv.mkDerivation rec {
>    pname = "crypto++";
> -  majorVersion = "5.6";
> -  version = "${majorVersion}.5";
> +  version = "8.2.0";
> +  majmin = builtins.head ( builtins.match "([[:digit:]]+\.[[:digit:]]+)\.*" version );

Oh we have that in `lib` ! TIL
