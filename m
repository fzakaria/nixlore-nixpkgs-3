From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptopp: 5.6.5 -> 8.2.0
Date: Mon, 28 Oct 2019 22:12:23 +0000
Message-ID: <72199.rc339816601@nixpkgs.nixlore.dev>
In-Reply-To: <72199.patch.82de91fe3032@nixpkgs.nixlore.dev>
References: <72199@nixpkgs.nixlore.dev> <72199.patch.82de91fe3032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72199#discussion_r339816601
X-GitHub-Login: jonringer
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

"8.2.0" -> "8.2"
```suggestion
  majmin = stdenv.lib.versions.majorMinor version;
```
