From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos-option: Print the outPath of derivation for option values.
Date: Fri, 19 Dec 2014 21:39:18 +0000
Message-ID: <5405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5405
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fix issue #5243, by filtering the output of the option before printing it.  The filtering is done in Nix, which prevent the strict evaluation from recursively iterating over the dependencies of the derivation produced by fetchurl.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5405
base-commit: d15cd4875f7d20f6e1db6fa83852da5af466d208
