From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: Add `singleThreaded` option. Off by default.
Date: Wed, 08 Apr 2020 10:45:48 +0000
Message-ID: <84382.rc405431744@nixpkgs.nixlore.dev>
In-Reply-To: <84382.patch.df907c4786e6@nixpkgs.nixlore.dev>
References: <84382@nixpkgs.nixlore.dev> <84382.patch.df907c4786e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84382#discussion_r405431744
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -146,7 +154,12 @@ stdenv.mkDerivation rec {
>      NO_BINARY_MODE = if stdenv.isx86_64
>          then toString (stdenv.hostPlatform != stdenv.buildPlatform)
>          else stdenv.hostPlatform != stdenv.buildPlatform;
> -  });
> +  } // (if !singleThreaded then {} else {

```suggestion
  } // (stdenv.lib.optionalAttrs singleThreaded {
```
