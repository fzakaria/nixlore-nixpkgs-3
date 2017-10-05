From: "doshitan" <doshitan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: buildTools no longer included in env
Date: Thu, 05 Oct 2017 02:02:48 +0000
Message-ID: <30114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30114
X-GitHub-Login: doshitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Short version

Something like http://lpaste.net/8194447006882594816 in a shell.nix would result in cabal-install being available to build the project with a simple `nix-shell`. Since 8a8f0408cd9b7fdda1095718107c800057658c44 it no longer does.


## Longer version

8a8f0408cd9b7fdda1095718107c800057658c44 moved `buildTools` (and `setupHaskellDepends`, among others) from `otherBuildInputs` to a new attribute `nativeBuildInputs`. These are then used as the `nativeBuildInputs` for the packages main derivation and `otherBuildInputs` are now regular `buildInputs`, but the `env` derivation was never updated to handle this split, so while previously the stuff now listed as `nativeBuildInputs` where included in `env`, they are not any longer.

Just adding the top level `nativeBuildInputs` to the `nativeBuildInputs` of the `env` derivation works and "feels" right since the build environment should have all the build tool related things in it. But I wasn't sure if that was the best solution since in e69c7f5641 @peti just moved the `setupHaskellDepends` into `otherBuildInputs` in order for them to picked up in `env` after they had been explicitly moved out of `otherBuildInputs` in 8a8f0408cd9b7fdda1095718107c800057658c44 and I don't know exactly how everything inter-plays, esp. with cross-compilation plans.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30114
