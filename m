From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include pkgconfig files
Date: Sun, 22 Sep 2019 18:06:27 +0000
Message-ID: <68927.rc326912867@nixpkgs.nixlore.dev>
In-Reply-To: <68927.rc326816753@nixpkgs.nixlore.dev>
References: <68927@nixpkgs.nixlore.dev> <68927.rc326816753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68927#discussion_r326912867
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -87,10 +109,4 @@ stdenvNoCC.mkDerivation (rec {
> [...]
>      maintainers = [ maintainers.bhipple ];
>    };
> - } // stdenvNoCC.lib.optionalAttrs stdenvNoCC.isLinux {
> -  # Since on Linux binaries are unmodified, we can make them
> -  # fixed-output derivations.
> -	outputHashAlgo = "sha256";
> -	outputHashMode = "recursive";
> -	outputHash = "101krzh2mjbfx8kvxim2zphdvgg7iijhbf9xdz3ad3ncgybxbdvw";

> That said, as mentioned before, I think we're probably OK to keep the derivation simple, since this isn't built on Hydra and since the src package saves us the network traffic of re-downloading it already.

Right, I wonder if it's worth complicating this more. MKL is not exactly a garden-variety library. Most users are probably in the data science/machine learning domain and have ample bandwidth anyway. And then it's nicer to have a derivation that is easy to understand and override.

I did notice I still have a stray `echo`s in the install phase, which I'll remove.
