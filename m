From: "Forkk" <forkk@forkk.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cask: fix issue with 'cask init' command
Date: Sun, 12 Apr 2015 22:40:38 +0000
Message-ID: <7351.patch.d385fd9111cc@nixpkgs.nixlore.dev>
In-Reply-To: <7351@nixpkgs.nixlore.dev>
References: <7351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7351/commits/d385fd9111cc133784e0c31b1a5cfeea8a1c6668
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix an issue where 'cask init' would fail due to missing template files.
---
 pkgs/applications/editors/emacs-modes/cask/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/emacs-modes/cask/default.nix b/pkgs/applications/editors/emacs-modes/cask/default.nix
index 90c32f0e2bc4..7d987e73b913 100644
--- a/pkgs/applications/editors/emacs-modes/cask/default.nix
+++ b/pkgs/applications/editors/emacs-modes/cask/default.nix
@@ -22,6 +22,11 @@ stdenv.mkDerivation rec {
     install -d "$out/bin"
     install bin/cask "$out/bin"
 
+    # We also need to install cask's templates in order for 'cask
+    # init' to work properly.
+    install -d "$out/templates"
+    install templates/* "$out/templates"
+
     # In order to work with cask's hard coded file paths (during bootstrap),
     # we have to create these links.
     ln -s "$out/share/emacs/site-lisp/"* "$out"
