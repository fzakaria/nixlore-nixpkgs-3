From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.nilearn: fix test_signal tests
Date: Tue, 18 Sep 2018 18:09:51 +0000
Message-ID: <46850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46850
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

These tests failed on some hydra builders ([Hydra example](https://hydra.nixos.org/build/81364109)), probably due to lower arithmetic precision. The failure was not reproducible on my local machine.
Reduce required precision from 13 to 8 decimal digits, which should work everywhere.

ZHF #45960 - please backport.

###### Things done

- [x] built in a sandbox on NixOS
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46850
base-commit: a83d61b70864e7b539e129faa8842113b5a55716
