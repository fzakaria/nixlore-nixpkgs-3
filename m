From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.compiler.ghc.841 is ghc 8.4.0
Date: Wed, 14 Mar 2018 20:54:14 +0000
Message-ID: <37026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37026
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The attribute name is `ghc841`, I'm expecting GHC 8.4.1, not GHC 8.4.0. There might be a reason, and I might have missed it from the doc, nevertheless goes completely against the principle of least surprise.

If I want to use GHC 8.4.1, but that compiler is not packaged, I'm expecting nix to fail and tell me that the derivation does not exist yet. The current behavior is that I have to figure out why the compiler I have does not behave like the one I'm expecting.
If I want to use GHC 8.4.0, and have to use `ghc841` instead, I'll be angry at Nix the next time I update nixpkgs and end up with a compiler I don't want.

### Steps to reproduce

``` shell
$ nix-shell -p 'haskell.compiler.ghc841' --run 'ghc --version'
The Glorious Glasgow Haskell Compilation System, version 8.4.0.20180224
```

## Technical details

The commit I ran from is 91a2ad21adcccc7061c2a5f27c0f980e784b6bd9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37026
