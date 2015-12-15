From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/31] melpaStablePackages: don't import all of pkgs
Date: Tue, 15 Dec 2015 18:41:44 +0000
Message-ID: <11750.patch.a338959da6fb@nixpkgs.nixlore.dev>
In-Reply-To: <11750@nixpkgs.nixlore.dev>
References: <11750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11750/commits/a338959da6fb976345aac467e2c0d2f9b2c4ac46
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/melpa-stable-packages.nix            | 4 ++--
 pkgs/top-level/all-packages.nix                              | 5 +++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
index 869c5549bfa6..bf8df730a777 100644
--- a/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
+++ b/pkgs/applications/editors/emacs-modes/melpa-stable-packages.nix
@@ -1,8 +1,8 @@
-pkgs: with pkgs;
+{ lib }:
 
 let
 
-  inherit (stdenv.lib) makeScope mapAttrs;
+  inherit (lib) makeScope mapAttrs;
 
   json = builtins.readFile ./melpa-stable-packages.json;
   manifest = builtins.fromJSON json;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74d3caabd6f1..e748f0b2fb02 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11652,8 +11652,9 @@ let
     inherit fetchurl lib stdenv texinfo;
   };
 
-  melpaStablePackages =
-    import ../applications/editors/emacs-modes/melpa-stable-packages.nix pkgs;
+  melpaStablePackages = import ../applications/editors/emacs-modes/melpa-stable-packages.nix {
+    inherit lib;
+  };
 
   melpaPackages = import ../applications/editors/emacs-modes/melpa-packages.nix {
     inherit lib;
