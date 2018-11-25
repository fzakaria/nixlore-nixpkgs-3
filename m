From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcHEAD seems to depend on ghc802 which is no longer in nixpkgs
Date: Sun, 25 Nov 2018 20:40:30 +0000
Message-ID: <51042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51042
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[This line in configuration-ghc-head.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-ghc-head.nix#L43) refers to `ghc802` but there's no `8.0.2.nix` in [.../compilers/ghc](
https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/ghc). This makes `nix-env -iA nixpkgs.ghcEnv` fail with a message along the lines of ``missing attribute `ghc802` in /longhashpath/configuration-ghc-head.nix line:...``

### Steps to reproduce

I ran `nix-channel --update` then `nix-env -u --leq`, however when running `nix-env -iA nixpkgs.ghcHEAD` the build simply started so the problem didn't seem to show up.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51042
