From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include pkgconfig files
Date: Sun, 22 Sep 2019 17:09:33 +0000
Message-ID: <68927.rc326910746@nixpkgs.nixlore.dev>
In-Reply-To: <68927.rc326816753@nixpkgs.nixlore.dev>
References: <68927@nixpkgs.nixlore.dev> <68927.rc326816753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68927#discussion_r326910746
X-GitHub-Login: bhipple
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

> Can we just update this hash with pkgconfig included? It should still be the same thing each time.

The pkg-config files reference `$out`, so as far as I know we can't have an up-front sha256.

If you do change the `mkl` derivation itself, make sure it can still be overridden / version-pinned in an overlay (e.g., don't hide the entire thing in a private let binding).  That said, as mentioned before, I think we're probably OK to keep the derivation simple, since this isn't built on Hydra and since the src package saves us the network traffic of re-downloading it already.
