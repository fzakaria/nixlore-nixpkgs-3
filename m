From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnat{,13,14,15,16}Packages: add sempiternal-aurora as maintainer
Date: Wed, 28 Oct 2026 03:19:33 +0000
Message-ID: <579911.patch.29d2363b87cd@nixpkgs.nixlore.dev>
In-Reply-To: <579911@nixpkgs.nixlore.dev>
References: <579911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579911/commits/29d2363b87cd00b46cc60b5e58250a650c06b535
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ada-modules/gnatcoll/bindings.nix | 5 ++++-
 pkgs/development/ada-modules/gnatcoll/core.nix     | 5 ++++-
 pkgs/development/ada-modules/gnatcoll/db.nix       | 5 ++++-
 pkgs/development/ada-modules/gnatprove/default.nix | 5 ++++-
 pkgs/development/ada-modules/gpr2/default.nix      | 5 ++++-
 pkgs/development/ada-modules/gprbuild/boot.nix     | 5 ++++-
 pkgs/development/ada-modules/xmlada/default.nix    | 5 ++++-
 7 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ada-modules/gnatcoll/bindings.nix b/pkgs/development/ada-modules/gnatcoll/bindings.nix
index 40b570d3ac3f..8bbf943a42d5 100644
--- a/pkgs/development/ada-modules/gnatcoll/bindings.nix
+++ b/pkgs/development/ada-modules/gnatcoll/bindings.nix
@@ -97,6 +97,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AdaCore/gnatcoll-bindings";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      sempiternal-aurora
+    ];
   };
 })
diff --git a/pkgs/development/ada-modules/gnatcoll/core.nix b/pkgs/development/ada-modules/gnatcoll/core.nix
index 717bb9b1b706..7070fe2ff937 100644
--- a/pkgs/development/ada-modules/gnatcoll/core.nix
+++ b/pkgs/development/ada-modules/gnatcoll/core.nix
@@ -72,7 +72,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://github.com/AdaCore/gnatcoll-core";
     description = "GNAT Components Collection - Core packages";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      sempiternal-aurora
+    ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/ada-modules/gnatcoll/db.nix b/pkgs/development/ada-modules/gnatcoll/db.nix
index 3222e15739e0..e08ade43f3b8 100644
--- a/pkgs/development/ada-modules/gnatcoll/db.nix
+++ b/pkgs/development/ada-modules/gnatcoll/db.nix
@@ -105,7 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "GNAT Components Collection - Database packages";
     homepage = "https://github.com/AdaCore/gnatcoll-db";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      sempiternal-aurora
+    ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/ada-modules/gnatprove/default.nix b/pkgs/development/ada-modules/gnatprove/default.nix
index ad583b2bb027..a07346854593 100644
--- a/pkgs/development/ada-modules/gnatprove/default.nix
+++ b/pkgs/development/ada-modules/gnatprove/default.nix
@@ -258,7 +258,10 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Software development technology specifically designed for engineering high-reliability applications";
     homepage = "https://github.com/AdaCore/spark2014";
-    maintainers = [ lib.maintainers.jiegec ];
+    maintainers = with lib.maintainers; [
+      jiegec
+      sempiternal-aurora
+    ];
     license = lib.licenses.gpl3;
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/development/ada-modules/gpr2/default.nix b/pkgs/development/ada-modules/gpr2/default.nix
index bf52e028f521..c9338a142afc 100644
--- a/pkgs/development/ada-modules/gpr2/default.nix
+++ b/pkgs/development/ada-modules/gpr2/default.nix
@@ -82,7 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
       llvm-exception
       gpl3Only
     ];
-    maintainers = with lib.maintainers; [ heijligen ];
+    maintainers = with lib.maintainers; [
+      heijligen
+      sempiternal-aurora
+    ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/ada-modules/gprbuild/boot.nix b/pkgs/development/ada-modules/gprbuild/boot.nix
index d9796db66bd6..c4c0f893d5c2 100644
--- a/pkgs/development/ada-modules/gprbuild/boot.nix
+++ b/pkgs/development/ada-modules/gprbuild/boot.nix
@@ -116,7 +116,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Multi-language extensible build tool";
     homepage = "https://github.com/AdaCore/gprbuild";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      sempiternal-aurora
+    ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/ada-modules/xmlada/default.nix b/pkgs/development/ada-modules/xmlada/default.nix
index 242a865b69c5..c539113dd0be 100644
--- a/pkgs/development/ada-modules/xmlada/default.nix
+++ b/pkgs/development/ada-modules/xmlada/default.nix
@@ -34,7 +34,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "XML/Ada: An XML parser for Ada";
     homepage = "https://github.com/AdaCore/xmlada";
-    maintainers = [ lib.maintainers.sternenseemann ];
+    maintainers = with lib.maintainers; [
+      sternenseemann
+      sempiternal-aurora
+    ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
   };
