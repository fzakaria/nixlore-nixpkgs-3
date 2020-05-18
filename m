From: "arkrost" <arkrost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: What is the difference with install nixpkgs.xxx and nixpkgs.haskellPackages.xxx
Date: Mon, 18 May 2020 01:16:22 +0000
Message-ID: <88042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88042
X-GitHub-Login: arkrost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I am stumped with installing a few haskell packages
```
arost ~/Projects > nix-env -f "<nixpkgs>" -iA haskellPackages.hlint haskellPackages.cabal2nix
installing 'hlint-3.1.1'
installing 'cabal2nix-2.15.3'
building '/nix/store/l3zqxfn3l5pd8d9ffyc2x78018v9yvcb-user-environment.drv'...
error: packages '/nix/store/bgp49zlcahfx7ss1h64yfhyp52yzq8zj-hlint-3.1.1/lib/links/libgmpxx.4.dylib' and '/nix/store/8w66h699jzjwnmc88sl111fzf0rp1rda-cabal2nix-2.15.3/lib/links/libgmpxx.4.dylib' have the same priority 5; use 'nix-env --set-flag priority NUMBER INSTALLED_PKGNAME' to change the priority of one of the conflicting packages (0 being the highest priority)
builder for '/nix/store/l3zqxfn3l5pd8d9ffyc2x78018v9yvcb-user-environment.drv' failed with exit code 1
error: build of '/nix/store/l3zqxfn3l5pd8d9ffyc2x78018v9yvcb-user-environment.drv' failed
arost ~/Projects > nix-env -f "<nixpkgs>" -iA hlint cabal2nix 
installing 'hlint-3.1.1'
installing 'cabal2nix-2.15.3'
building '/nix/store/bd0mpv69nz2yrj4ig29s736lm3rcanb1-user-environment.drv'...
created 164 symlinks in user environment
```
What is the difference between two install commands?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88042
