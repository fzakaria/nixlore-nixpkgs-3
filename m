From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Infinite recursion in Haskell overlays for some packages
Date: Sat, 21 Mar 2020 18:47:39 +0000
Message-ID: <83098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83098
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Under nixos-unstable, as of at most a couple days ago, overlays that used to work suddenly undergo infinite recursion.

**To Reproduce**
Steps to reproduce the behavior:
1. Try and build this shell
```nix
{ nixpkgs ? import <nixpkgs> {
  overlays =
    [
      (self: super: {
        haskellPackages = super.haskellPackages.extend(selfH: superH: rec {
          time-compat =
            super.haskellPackages.callCabal2nix
              "time-compat"
              (super.fetchFromGitHub
                {
                  owner = "phadej";
                  repo = "time-compat";
                  rev = "822e39074222ee01222c515a447c62a7df611ca3";
                  sha256 = "1di817ayj4xz43l3msahp8lxzf3slqmm8jdslcq6cik2m0ci962a";
                })
              {}
          ;
        });
      })
    ];
}
}:
nixpkgs.mkShell {
  buildInputs = [
    nixpkgs.haskellPackages.ghcide
  ];
}
```
**Expected behavior**
It used to work, and now it says infinite recursion. I'm not sure whether it was never supposed to work, but I don't think I'm doing anything wrong.

Works on nixos-20.03
Fails on nixos-unstable (as of recently)

I'm going to try and bisect the issue now.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83098
