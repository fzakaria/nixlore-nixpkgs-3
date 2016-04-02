From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Remove pkgs aliases
Date: Sat, 02 Apr 2016 16:43:47 +0000
Message-ID: <14398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14398
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This branch aims at keeping the same hashes, but only removing aliases reported by the static analysis added in #10851 .

This branch aims at solving one of the problem which should be fixed to make the #10851 hypothesis hold, which is that all packages are defined in the first "generation" of Nixpkgs evaluation.

Thus transforming the following attribute accesses:
```
   +-----------+
   |           |
   |  nixpkgs  |
   |           |        +-----------+
   |   gen 3   |        |           |
   |           |        |  nixpkgs  |
   +----^------+        |           |        +-----------+
        |               |   gen 2   |        |           |   nix-build -A foo
        +---------------+           |        |  nixpkgs  |                 +
  foo_4 = callPackage…  +----^------+        |           |                 |
                             |               |   gen 1   <-----------------+
                             +---------------+           |
                         foo = foo_4;        +-----------+
```
Into something like:
```
                        +-----------+
                        |           |
                        |  nixpkgs  |
                        |           |
                        |   gen 2   |
                        |           |
                        +----^------+
                             |
                             +------------------+
                       foo_4 = callPackage…     |
                                             +-----------+
                                             |           |   nix-build -A foo
                                             |  nixpkgs  |                 +
                             +--------------->           |                 |
                             |               |   gen 1   <-----------------+
                             +---------------+           |
                         foo = self.foo_4;   +-----------+
```
These changes are likely to bit-rot over time, thus this pull request is a meta issue / staging area for patches which are pending for review.

cc @edolstra

update: rephrase, to make statements clearer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14398
base-commit: ab707cf8dff0a1e67ea705f62739da5917601bb3
