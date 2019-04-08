From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs-modes: replace melpa-generated with json format
Date: Mon, 08 Apr 2019 20:43:47 +0000
Message-ID: <59189.patch.d65f1b20c3dc@nixpkgs.nixlore.dev>
In-Reply-To: <59189@nixpkgs.nixlore.dev>
References: <59189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59189/commits/d65f1b20c3dc269d4f26c7930cb179aabe3ca2db
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This approach has several differences with emacs2nix:

- the updater uses a downloaded recipes.json and archive.json for commit information, it uses a local checkout only for hashing the recipes
- the generated file is JSON
- the updater is written in emacs lisp
- prefetch errors are put into an error key in the JSON, for review + meta.broken attributes are generated from it

The updater re-uses the existing generated file to memoize prefetched content-sha256s for commits, thus prefetching should normally be quite fast.
---
 .../editors/emacs-modes/libgenerated.nix      |     90 +
 .../editors/emacs-modes/melpa-generated.nix   | 111400 ---------------
 .../editors/emacs-modes/melpa-packages.nix    |     38 +-
 .../emacs-modes/melpa-stable-generated.nix    |  56691 --------
 .../emacs-modes/melpa-stable-packages.nix     |     45 +-
 .../emacs-modes/recipes-archive-melpa.json    |  96458 +++++++++++++
 .../editors/emacs-modes/update-melpa          |      8 +
 .../editors/emacs-modes/update-melpa.el       |    434 +
 .../editors/emacs-modes/updater-emacs.nix     |     29 +
 pkgs/top-level/emacs-packages.nix             |      2 +-
 10 files changed, 97085 insertions(+), 168110 deletions(-)
 create mode 100644 pkgs/applications/editors/emacs-modes/libgenerated.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/melpa-generated.nix
 delete mode 100644 pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix
 create mode 100644 pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json
 create mode 100755 pkgs/applications/editors/emacs-modes/update-melpa
 create mode 100644 pkgs/applications/editors/emacs-modes/update-melpa.el
 create mode 100644 pkgs/applications/editors/emacs-modes/updater-emacs.nix

[nixlore: this patch is 9177392 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/libgenerated.nix b/pkgs/applications/editors/emacs-modes/libgenerated.nix
diff --git a/pkgs/applications/editors/emacs-modes/melpa-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-generated.nix
diff --git a/pkgs/applications/editors/emacs-modes/melpa-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-packages.nix
diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix
diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
diff --git a/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json b/pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json
diff --git a/pkgs/applications/editors/emacs-modes/update-melpa b/pkgs/applications/editors/emacs-modes/update-melpa
diff --git a/pkgs/applications/editors/emacs-modes/update-melpa.el b/pkgs/applications/editors/emacs-modes/update-melpa.el
diff --git a/pkgs/applications/editors/emacs-modes/updater-emacs.nix b/pkgs/applications/editors/emacs-modes/updater-emacs.nix
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d65f1b20c3dc269d4f26c7930cb179aabe3ca2db.patch
