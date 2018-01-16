From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/release.nix: More refactoring for multi-arch
Date: Tue, 16 Jan 2018 20:16:21 +0000
Message-ID: <33951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33951
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, even if you pass `supportedSystems = [ "aarch64-linux" ]` you
end up with e.g. `nixos.tests.docker` which actually silently runs on
x86_64-linux. Using the new callTestOnTheseSystems fixes that.
    
As a side-effect, this also causes renames of e.g. `nixos.tests.docker` -> `nixos.tests.docker.x86_64-linux`, which is IMHO a good thing since it's makes them consistent with the rest of the tests.

Note: this doesn't fix all such instances, only two common patters. More fixes will come later.

Effect on aarch64-unstable: https://hydra.nixos.org/eval/1426827#tabs-removed

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33951
base-commit: 03c6be8654d67f72816d18a6b1d21b44f85c46f2
