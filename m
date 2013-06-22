From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/47] Remove unnecessary function arguments from buildEmacsPackage
Date: Sat, 22 Jun 2013 00:04:31 +0000
Message-ID: <664.patch.d3940bf49ed1@nixpkgs.nixlore.dev>
In-Reply-To: <664@nixpkgs.nixlore.dev>
References: <664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/664/commits/d3940bf49ed14eaf1349b22c8e8c0a44f6da0efe
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Moritz Ulrich <moritz@tarn-vedra.de>
---
 pkgs/applications/editors/emacs-modes/package-el/default.nix | 2 +-
 pkgs/top-level/emacs-packages.nix                            | 2 --
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/package-el/default.nix b/pkgs/applications/editors/emacs-modes/package-el/default.nix
index de8b93151af3..61955bf735fd 100644
--- a/pkgs/applications/editors/emacs-modes/package-el/default.nix
+++ b/pkgs/applications/editors/emacs-modes/package-el/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, runCommand, emacs, gnutar}:
+{ stdenv, emacs }:
 
 args @ { name, src, deps ? [], ... }:
 
diff --git a/pkgs/top-level/emacs-packages.nix b/pkgs/top-level/emacs-packages.nix
index 0f1cc12d80c3..e462f44cc1ba 100644
--- a/pkgs/top-level/emacs-packages.nix
+++ b/pkgs/top-level/emacs-packages.nix
@@ -8,8 +8,6 @@ rec {
   buildEmacsPackage = import ../applications/editors/emacs-modes/package-el {
     inherit stdenv;
     inherit emacs;
-    inherit (pkgs) runCommand;
-    inherit (pkgs) gnutar;
   };
 
   # inherit (pkgs) callPackage;
