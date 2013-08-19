From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.ghc-mod: Wrap and use ghc-get-packages to allow the use of all available modules
Date: Mon, 19 Aug 2013 12:47:57 +0000
Message-ID: <842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/842
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When one installs a Haskell library using Nix, the library is installed to a separate store location and added to the environments path. When ghc is called, a wrapper is used to add various `-package-db` flags to make these packages available. However, `ghc-mod` is not called with these flags, and so the user is only able to use `ghc-mod` in a very limited manner.

We should provide a wrapper around `ghc-mod` that makes the same packages available as are available for use in GHCi.

I've had a little play, and this should be as simple as calling `ghc-get-packages.sh`, and then wrapping every `-package-db foo` pair as `-g "-package-db foo"` and slightly reorganising the parameters. My bash-fu isn't quite good enough to have a patch ready, but I will have a stab at this unless someone beats me (and by all means if it's easier, just do it!).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/842
