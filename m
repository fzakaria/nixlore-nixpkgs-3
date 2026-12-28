From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jbofihe: fix build on darwin
Date: Mon, 28 Dec 2026 03:22:21 +0000
Message-ID: <608327.patch.0b46baddcea0@nixpkgs.nixlore.dev>
In-Reply-To: <608327@nixpkgs.nixlore.dev>
References: <608327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608327/commits/0b46baddcea02cf09548167a9816547ead8bbac6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit f75c568f9430628c2d00361ec7ea93cee2e5a351)
---
 .../jb/jbofihe/fix-unaligned-pointers.patch   | 26 +++++++++++++++++++
 pkgs/by-name/jb/jbofihe/package.nix           |  5 ++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/jb/jbofihe/fix-unaligned-pointers.patch

diff --git a/pkgs/by-name/jb/jbofihe/fix-unaligned-pointers.patch b/pkgs/by-name/jb/jbofihe/fix-unaligned-pointers.patch
new file mode 100644
index 000000000000..9abe18a560d9
--- /dev/null
+++ b/pkgs/by-name/jb/jbofihe/fix-unaligned-pointers.patch
@@ -0,0 +1,26 @@
+From 3b180e020d7d1d3b2603cd5a6c944f341e7507ea Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 23 Nov 2026 03:59:09 -0300
+Subject: [PATCH] Fix linking on arm64 macOS by not packing CmavoCell
+
+Assisted-by: Claude Code (claude-opus-5-5)
+---
+ cmavotab.h | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/cmavotab.h b/cmavotab.h
+index 2bed1b5..a43dfc4 100644
+--- a/cmavotab.h
++++ b/cmavotab.h
+@@ -778,7 +778,7 @@ typedef struct {
+   CmavoCodes code;
+   SelmaoCodes ssm_code; /* e.g. KOhA2 */
+   char *meaning;
+-} __attribute__ ((packed)) CmavoCell;
++} CmavoCell;
+ 
+ extern CmavoCell cmavo_table[];
+ extern char *selmao_names[];
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/jb/jbofihe/package.nix b/pkgs/by-name/jb/jbofihe/package.nix
index 8bd66a04af6d..192cc97bc778 100644
--- a/pkgs/by-name/jb/jbofihe/package.nix
+++ b/pkgs/by-name/jb/jbofihe/package.nix
@@ -22,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
     # fix build with gcc14:
     # https://github.com/lojban/jbofihe/pull/19
     ./fix-gcc14-errors.patch
+    # fix linking on aarch64-darwin:
+    # https://github.com/lojban/jbofihe/pull/21
+    ./fix-unaligned-pointers.patch
   ];
 
   nativeBuildInputs = [
@@ -30,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
+  makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
+
   doCheck = true;
   checkPhase = ''
     runHook preCheck
