From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Split all-packages.nix
Date: Sat, 10 Oct 2015 17:50:42 +0000
Message-ID: <10307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10307
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is moves the header & footer of `all-packages.nix` into a separated file named `all-packages-wrapper.nix`.  To do so, I added a new list of arguments to the `all-packages.nix` which is the explicit list of dependencies, and that we can reduce over time by making it part of the list of paclkages. (`system`, `bootStdenv`, `noSysDir`, …)

Later we should change the way we handle self-references (`self` & `pkgs`) such that we can follow the same scheme as done in haskellPackages (`self` & `super`).

These modifications are made to simplify the way we can add additional logic to our list of packages.

Note: This patch does not change the sha1 of derivations.
Note: This patch fix the indentation issue of `all-packages.nix`.
cc @peti @domenkozar @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10307
base-commit: d7c0612f4bf8f92cc75a29ed6619221ace049644
