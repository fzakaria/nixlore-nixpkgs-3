From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] fixup! stdenv: introduce env dict exporting vars
Date: Tue, 31 Dec 2019 07:30:00 +0000
Message-ID: <76732.patch.7c4736767736@nixpkgs.nixlore.dev>
In-Reply-To: <76732@nixpkgs.nixlore.dev>
References: <76732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76732/commits/7c47367677365ce2ad8e92805410b3ea230b67c4
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/extra-target-flags.nix           | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/extra-target-flags.nix b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
index bce9a8d47381..6a37f3d1202f 100644
--- a/pkgs/development/compilers/gcc/common/extra-target-flags.nix
+++ b/pkgs/development/compilers/gcc/common/extra-target-flags.nix
@@ -5,7 +5,7 @@ let
 in
 
 {
-  EXTRA_TARGET_FLAGS = let
+  EXTRA_TARGET_FLAGS = builtins.toString (let
       mkFlags = dep: lib.optionals (targetPlatform != hostPlatform && dep != null) ([
         "-idirafter ${lib.getDev dep}${dep.incdir or "/include"}"
       ] ++ stdenv.lib.optionals (! crossStageStatic) [
@@ -13,9 +13,9 @@ in
       ]);
     in mkFlags libcCross
     ++ lib.optionals (!crossStageStatic) (mkFlags threadsCross)
-    ;
+    );
 
-  EXTRA_TARGET_LDFLAGS = let
+  EXTRA_TARGET_LDFLAGS = builtins.toString (let
       mkFlags = dep: lib.optionals (targetPlatform != hostPlatform && dep != null) ([
         "-Wl,-L${lib.getLib dep}${dep.libdir or "/lib"}"
       ] ++ (if crossStageStatic then [
@@ -26,5 +26,5 @@ in
       ]));
     in mkFlags libcCross
     ++ lib.optionals (!crossStageStatic) (mkFlags threadsCross)
-    ;
+    );
 }
