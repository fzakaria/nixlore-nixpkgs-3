From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to resolve recursive library/test dependencies in Haskell?
Date: Sun, 21 Jan 2018 15:40:01 +0000
Message-ID: <34110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34110
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suppose I have two packages: `lib` and `test-util`. The `test-util` library depends on the `lib` library and the tests of `lib` depend on the `test-util` library. I have created [an example of such a project](https://github.com/kirelagin/haskell-cycle-test) and it works just fine with `stack test`.

`stack2nix` (or `cabal2nix`) produces an expression that separates the dependencies into `libraryHaskellDepends` and `testHaskellDepends` but then the builder [concatenates everything together](https://github.com/NixOS/nixpkgs/blob/e4f3fe051e4becd7d42201fa98619c2179908b45/pkgs/development/haskell-modules/generic-builder.nix#L172) and it results in a cycle.

Would it be possible to produce separate derivations for the library and for its tests and then probably combine them into a single derivation to preserve the old behaviour?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34110
