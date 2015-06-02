From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC 7.6.x can't run Haddock on Darwin
Date: Tue, 02 Jun 2015 12:41:29 +0000
Message-ID: <8129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8129
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to install random-1.1 on darwin it fails with

```
haddockPhase
Running Haddock for random-1.1...
Running hscolour for random-1.1...
Preprocessing library random-1.1...
Preprocessing test suite 'TestRandomRs' for random-1.1...
Preprocessing test suite 'TestRandomIOs' for random-1.1...
Preprocessing test suite 'T7936' for random-1.1...
Preprocessing library random-1.1...
Warning: The documentation for the following packages are not installed. No
links will be generated to these packages: rts-1.0

System/Random.hs:2:2: parse error on input `#'
Haddock coverage:
builder for ‘/nix/store/5k6hmnivpjxpfnn1q220zps5czbban16-haskell-random-1.1.drv’ failed with exit code 1
```

as per @peti putting `doHaddock = false;` to the expression of `random` in pkgs/development/haskell-modules/hackage-packages.nix works as a workaround.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8129
