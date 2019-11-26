From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] stdenv, haskell: bonafied GHCJS cross compilation without stdenv.cc
Date: Tue, 26 Nov 2019 04:23:34 +0000
Message-ID: <74090.rc350538049@nixpkgs.nixlore.dev>
In-Reply-To: <74090.patch.87379637357f@nixpkgs.nixlore.dev>
References: <74090@nixpkgs.nixlore.dev> <74090.patch.87379637357f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74090#discussion_r350538049
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
> @@ -51,12 +51,18 @@ in lib.init bootStages ++ [
> [...]
>               then buildPackages."androidndkPkgs_${crossSystem.ndkVer}".clang
>             else if targetPlatform.isGhcjs
> -             then null
> +             # Need to use `throw` so tryEval for splicing works, ugh.  Using
> +             # `null` or skipping the attribute would cause an eval failure
> +             # `tryEval` wouldn't catch, wrecking accessing previous stages
> +             # when there is a C compiler and everything should be fine.
> +             then throw "no C compile provided for this platform"

```suggestion
             then throw "no C compiler provided for this platform"
```
