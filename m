From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 2.6.4 -> 2.6.5
Date: Tue, 15 Dec 2026 22:23:18 +0000
Message-ID: <602978.patch.1ad98e35350e@nixpkgs.nixlore.dev>
In-Reply-To: <602978@nixpkgs.nixlore.dev>
References: <602978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602978/commits/1ad98e35350e8129784d137f6b8596658f1249d1
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Faugus/faugus-launcher/compare/2.6.4...2.6.5

Changelog: https://github.com/Faugus/faugus-launcher/releases/tag/2.6.5
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 64da0cda76f0..967367d3e1ad 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -7,6 +7,7 @@
   glib-networking,
   gnugrep,
   gobject-introspection,
+  gogdl,
   gst_all_1,
   icoextract,
   legendary-gl,
@@ -29,13 +30,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.6.4";
+  version = "2.6.5";
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-3f62pHgV1rVjQs5fldXgAFg2I46Y1lMtlACh2v/MXEU=";
+    hash = "sha256-KBe8JXKuhn5jMlKEDnZgvWcZXdnxgx2k+pIwcDdQDRw=";
   };
 
   postPatch = ''
@@ -44,7 +45,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
     substituteInPlace faugus/path_manager.py \
       --replace-fail "PathManager.user_data('faugus-launcher/umu-run')" "'${lib.getExe umu-launcher}'" \
-      --replace-fail "PathManager.user_data('faugus-launcher/legendary')" "'${lib.getExe legendary-gl}'"
+      --replace-fail "PathManager.user_data('faugus-launcher/legendary')" "'${lib.getExe legendary-gl}'" \
+      --replace-fail "PathManager.user_data('faugus-launcher/gogdl')" "'${lib.getExe gogdl}'"
   ''
   + lib.optionalString lsfgSupport ''
     substituteInPlace faugus/path_manager.py \
