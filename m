From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include pkgconfig files
Date: Fri, 20 Sep 2019 21:58:43 +0000
Message-ID: <68927.rc326816753@nixpkgs.nixlore.dev>
In-Reply-To: <68927.patch.9f25e955761d@nixpkgs.nixlore.dev>
References: <68927@nixpkgs.nixlore.dev> <68927.patch.9f25e955761d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68927#discussion_r326816753
X-GitHub-Login: matthewbauer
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

Can we just update this hash with pkgconfig included? It should still be the same thing each time.
