From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Fri, 13 Jan 2017 05:09:57 +0000
Message-ID: <21388.rc95938752@nixpkgs.nixlore.dev>
In-Reply-To: <21388.patch.3d3836bde367@nixpkgs.nixlore.dev>
References: <21388@nixpkgs.nixlore.dev> <21388.patch.3d3836bde367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388#discussion_r95938752
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -1,9 +1,12 @@
> [...]
> -let
> -  python = python2;
> -in stdenv.mkDerivation rec {
> +, pythonSupport ? null }:
> +
> +stdenv.mkDerivationWithCrossArg(cross:
> +  let
> +    pythonSupportReally = if pythonSupport != null then pythonSupport

Please do something like `pythonSupportReally`, matching the others, so the body of this stays the same.
