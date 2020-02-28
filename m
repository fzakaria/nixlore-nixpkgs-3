From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal2nix: split into a lightweight version and a wrapper
Date: Fri, 28 Feb 2020 16:07:17 +0000
Message-ID: <81125.c592580614@nixpkgs.nixlore.dev>
In-Reply-To: <81125@nixpkgs.nixlore.dev>
References: <81125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81125#issuecomment-592580614
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really: we want `make-package-set.nix` to use the `justStaticExecutables` version to avoid the gigantic closure of haskell libraries. From there, I thought that is would be nice to make sure the actual cabal2nix binaries are shared between `make-package-set.nix` and the top-level `cabal2nix`m which implies using both `justStaticExecutables` and `generateOptparseApplicativeCompletion`, and maybe having a way to share these.

On the other hand, we can decide we don't care about the (binary) duplication, and just use `justStaticExecutables buildHaskellPackages.cabal2nix` in `make-package-set.nix`. However, this would mean using a different cabal2nix for each version of ghc, which may not be what we want.

In the end, if the duplication of binary is acceptable, then changing `make-package-set.nix` to use `justStaticExecutables buildPackages.haskellPackages.cabal2nix` and leaving the top-level unchanged might be a good solution. What do you think?
