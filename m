From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackagesNg: 2018-07-15 update
Date: Mon, 16 Jul 2018 12:07:53 +0000
Message-ID: <43609.patch.d3cea4860862@nixpkgs.nixlore.dev>
In-Reply-To: <43609@nixpkgs.nixlore.dev>
References: <43609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43609/commits/d3cea4860862754d74f60a4332c24b646f1446c9
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All package sets are simultaneously updated to accommodate changes to
package-build. Due to new restrictions in package-build, all packages using
`melpaBuild` must now provide a recipe file, even those packages which are not
included in upstream MELPA.
---
 .../editors/emacs-modes/elpa-generated.nix    |   768 +-
 .../emacs-modes/filesets-plus/default.nix     |     2 +-
 .../emacs-modes/font-lock-plus/default.nix    |     2 +-
 .../editors/emacs-modes/header2/default.nix   |     2 +-
 .../editors/emacs-modes/hexrgb/default.nix    |     2 +-
 .../emacs-modes/lib-requires/default.nix      |     2 +-
 .../editors/emacs-modes/melpa-generated.nix   | 57454 +++++++++++-----
 .../emacs-modes/melpa-stable-generated.nix    | 27787 +++++---
 .../editors/emacs-modes/org-generated.nix     |    21 +-
 .../emacs-modes/thingatpt-plus/default.nix    |     2 +-
 pkgs/build-support/emacs/melpa.nix            |    85 +-
 pkgs/build-support/emacs/melpa2nix.el         |    38 +-
 pkgs/top-level/all-packages.nix               |     2 +-
 pkgs/top-level/emacs-packages.nix             |    77 +-
 14 files changed, 58047 insertions(+), 28197 deletions(-)

[nixlore: this patch is 7121390 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/editors/emacs-modes/elpa-generated.nix b/pkgs/applications/editors/emacs-modes/elpa-generated.nix
diff --git a/pkgs/applications/editors/emacs-modes/filesets-plus/default.nix b/pkgs/applications/editors/emacs-modes/filesets-plus/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/font-lock-plus/default.nix b/pkgs/applications/editors/emacs-modes/font-lock-plus/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/header2/default.nix b/pkgs/applications/editors/emacs-modes/header2/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/hexrgb/default.nix b/pkgs/applications/editors/emacs-modes/hexrgb/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/lib-requires/default.nix b/pkgs/applications/editors/emacs-modes/lib-requires/default.nix
diff --git a/pkgs/applications/editors/emacs-modes/melpa-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-generated.nix
diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-generated.nix
diff --git a/pkgs/applications/editors/emacs-modes/org-generated.nix b/pkgs/applications/editors/emacs-modes/org-generated.nix
diff --git a/pkgs/applications/editors/emacs-modes/thingatpt-plus/default.nix b/pkgs/applications/editors/emacs-modes/thingatpt-plus/default.nix
diff --git a/pkgs/build-support/emacs/melpa.nix b/pkgs/build-support/emacs/melpa.nix
diff --git a/pkgs/build-support/emacs/melpa2nix.el b/pkgs/build-support/emacs/melpa2nix.el
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d3cea4860862754d74f60a4332c24b646f1446c9.patch
