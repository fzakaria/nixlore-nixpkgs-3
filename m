From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Don't include the haskell version in haskell packages that are libraries and executables
Date: Fri, 25 Apr 2014 22:54:30 +0000
Message-ID: <2400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2400
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the cabal builder only checks if `isLibrary` is true and if so adds the `haskell-` prefix and the `ghc-${version}` suffix to the name, but some packages (like `haskellPackages.darcs`) contain both executables AND libraries, and probably should get the non-haskell-specific name as a result.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2400
