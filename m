From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfitsio: 3.450 -> 3.47
Date: Mon, 15 Jul 2019 21:52:50 +0000
Message-ID: <64474.rc303653035@nixpkgs.nixlore.dev>
In-Reply-To: <64474.patch.b16ae1a77d64@nixpkgs.nixlore.dev>
References: <64474@nixpkgs.nixlore.dev> <64474.patch.b16ae1a77d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64474#discussion_r303653035
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cfitsio/default.nix b/pkgs/development/libraries/cfitsio/default.nix
> @@ -2,22 +2,25 @@
> [...]
>  # Optional dependencies
>  , bzip2 ? null }:
> -
> -stdenv.mkDerivation rec {
> +let
> +  trimmedVersion = "3.47";
> +in stdenv.mkDerivation rec {
>    name = "cfitsio-${version}";

nitpick:
```suggestion
  pname = "cfitsio";
```


@xbreak what do you think about using just `3.47` for the version?
