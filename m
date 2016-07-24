From: "jml" <jml@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No way to have Haskell executable (or test) depend on binary at runtime
Date: Sun, 24 Jul 2016 09:03:02 +0000
Message-ID: <17226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17226
X-GitHub-Login: jml
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to have a Haskell binary (and also some Haskell tests) execute standard, non-Haskell binaries at runtime (e.g. `tree`, `git`, `ssh`). 

However, there seems to be no way to write a `mkDerivation` expression that expresses this dependency.
### Steps to reproduce

https://github.com/jml/nix-haskell-example has a minimal example of what I want to do that demonstrates the problem.

Simply:
- write some Haskell code that uses `callCommand` or similar to execute a binary assuming it is on the PATH
- try to package that in Nix
- observe that on running, the binary is not available
## Technical details
- System: this occurs on NixOS 16.03 and on Darwin
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre83147.df89584

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17226
