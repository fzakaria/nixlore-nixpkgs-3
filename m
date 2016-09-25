From: "Alexandre Px" <al@px.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fix editorconfig emplacement
Date: Sun, 25 Sep 2016 19:30:35 +0000
Message-ID: <18958.patch.7669723a4496@nixpkgs.nixlore.dev>
In-Reply-To: <18958@nixpkgs.nixlore.dev>
References: <18958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18958/commits/7669723a44961d6f59de3714a523c627da3becb8
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 31 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9ed81d279360..c4d123ee014b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6182,7 +6182,22 @@ in modules // {
     };
   });
 
+  editorconfig = buildPythonPackage rec {
+    name = "editorconfig";
+
+    src = pkgs.fetchgit {
+      url = "https://github.com/editorconfig/editorconfig-core-py.git";
+      rev = "582fbd04f9b31eb518afda56e2fc5378d24a07d6";
+      sha256 = "0gapdrnw6wc75vq867ki2vhsynqn82jb80knf1d704db99cgbnjb";
+    };
 
+    meta = {
+      homepage = "http://editorconfig.org";
+      description = "EditorConfig File Locator and Interpreter for Python";
+      license = stdenv.lib.licenses.psfl;
+    };
+  };
+  
   elasticsearchdsl = buildPythonPackage (rec {
     name = "elasticsearch-dsl-0.0.9";
 
@@ -7317,22 +7332,6 @@ in modules // {
     };
   };
 
-  editorconfig = buildPythonPackage rec {
-    name = "editorconfig";
-
-    src = pkgs.fetchgit {
-      url = "https://github.com/editorconfig/editorconfig-core-py.git";
-      rev = "582fbd04f9b31eb518afda56e2fc5378d24a07d6";
-      sha256 = "0gapdrnw6wc75vq867ki2vhsynqn82jb80knf1d704db99cgbnjb";
-    };
-
-    meta = {
-      homepage = "http://editorconfig.org";
-      description = "EditorConfig File Locator and Interpreter for Python";
-      license = stdenv.lib.licenses.psfl;
-    };
-  };
-  
   jsbeautifier = buildPythonApplication rec {
     name = "jsbeautifier-1.6.4";
 
