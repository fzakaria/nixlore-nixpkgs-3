From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rewriting mk/build.mk in GHC HEAD derivation breaks developer workflow
Date: Thu, 01 Feb 2018 09:35:06 +0000
Message-ID: <34485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34485
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I have a `shell.nix` file which inherits the build logic from the HEAD derivation along with additional development dependencies which I use to work on GHC. The motivation for doing this is so that all
the configure flags are set correctly and in one place rather than having to duplicate the logic locally. 

Some recent changes by @Ericson2314 broke this workflow as now running `configurePhase` overwrites my local `mk/build.mk`. I don't think the script should modify this file at all and instead directly set the necessary vars when running the commands which need them.

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34485
