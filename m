From: "Thomas Mader" <thomas.mader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldc: Remove dynamiccompile tests for Darwin too
Date: Wed, 10 Jan 2018 21:50:21 +0000
Message-ID: <33723.patch.81d289fed0cd@nixpkgs.nixlore.dev>
In-Reply-To: <33723@nixpkgs.nixlore.dev>
References: <33723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33723/commits/81d289fed0cddab7a6ea8c251b45ae95e1fb16f5
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ldc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/ldc/default.nix b/pkgs/development/compilers/ldc/default.nix
index d11df241e2af..5fc8c7837a4a 100644
--- a/pkgs/development/compilers/ldc/default.nix
+++ b/pkgs/development/compilers/ldc/default.nix
@@ -58,9 +58,9 @@ let
         rm tests/d2/dmd-testsuite/runnable/variadic.d
     ''
 
-    + stdenv.lib.optionalString (stdenv.hostPlatform.isLinux && !bootstrapVersion) ''
-	# http://forum.dlang.org/thread/xtbbqthxutdoyhnxjhxl@forum.dlang.org
-	rm -r tests/dynamiccompile
+    + stdenv.lib.optionalString (!bootstrapVersion) ''
+	    # http://forum.dlang.org/thread/xtbbqthxutdoyhnxjhxl@forum.dlang.org
+	    rm -r tests/dynamiccompile
     '';
 
     ROOT_HOME_DIR = "$(echo ~root)";
