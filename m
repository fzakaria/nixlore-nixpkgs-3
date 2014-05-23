From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Let cabal builder set --enable-executable-profiling
Date: Fri, 23 May 2014 19:45:50 +0000
Message-ID: <2734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2734
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When we're building Haskell packages with profiling and `isLibrary = true;`, the `--enable-library-profiling` is set and it's all fine and dandy but it seems that there is no handling if we have `isExecutable = true` and are building with profiling.

Seems like extra clauses should be added to https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cabal/default.nix#L68

Currently I have to pass in `configureFlags = [ "--enable-executable-profiling" ];` manually. I also had to pass `-rtsopts` GHC flag for it to work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2734
