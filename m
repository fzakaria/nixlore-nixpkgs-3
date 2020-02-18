From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [19.09] nixos/release-combined; migrate constituents list to strings
Date: Tue, 18 Feb 2020 17:00:13 +0000
Message-ID: <80454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80454
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As of a few days ago hydra has a different GC configuration that leads
to eval failures when the tested job has a direct dependency on all
the tests. This is an attempt at migrating the old list of jobs to the
new format while keeping the logic and the tests the same.

Currently channel bumps of nixos-19.09 are being blocked. This should unblock it.

###### Things done
Testing eval for the new format doesn't seem to be straight forward from my point of view and my laptop lacks enough memory to do it..

Hopefully someone with the right flavor and version of nix installed can use the new `nix hydra-eval-jobs` command to test this.

----
cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80454
base-commit: ad952ac771964093dd060af3e11282e018ffbf82
