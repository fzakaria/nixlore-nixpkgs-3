From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/47] Revert "Group Emacs packages by their source archives (ELPA, Marmalade, etc.)."
Date: Sat, 22 Jun 2013 00:05:08 +0000
Message-ID: <664.patch.cdc8848afbd3@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/cdc8848afbd3fe3c70816100d14ca6353785408c
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grouping of packages by their respective repository causes too
much complexity when resolving duplicate packages by their version.

This patch reverts commit a5bfcb03592d56293eee261947b88e158ed66f88 and
introduces meta.repository which contains the name of the repository.

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 .../scripts/generate-emacs-packages.el        |   68 +-
 .../emacs-modes/package-el/default.nix        |    2 +-
 pkgs/top-level/emacs-packages-generated.nix   | 6382 ++++++++++++-----
 pkgs/top-level/emacs-packages.nix             |    9 +-
 4 files changed, 4726 insertions(+), 1735 deletions(-)

[nixlore: this patch is 343609 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/maintainers/scripts/generate-emacs-packages.el b/maintainers/scripts/generate-emacs-packages.el
diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
diff --git a/pkgs/top-level/emacs-packages-generated.nix b/pkgs/top-level/emacs-packages-generated.nix
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/cdc8848afbd3fe3c70816100d14ca6353785408c.patch
