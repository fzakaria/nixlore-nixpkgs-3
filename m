From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] GIO_EXTRA_MODULES option as a list of paths
Date: Wed, 12 Mar 2014 13:23:08 +0000
Message-ID: <1929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1929
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The environment variable `GIO_EXTRA_MODULES` can be a list of paths. It does not have to be a single path.

Currently it is defined only in `xfce.nix` and `gnome3.nix` as strings.

This change will make it possible to merge definitions from different modules. Without the change a merge error occurs because options of type string cannot be merged.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1929
base-commit: 844d246d2dd0b148d5a6c6fc8cb6a0b77b190a62
