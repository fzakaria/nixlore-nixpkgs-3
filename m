From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/41] cygwin: rebase fix
Date: Tue, 26 May 2015 10:35:39 +0000
Message-ID: <8003.patch.d1347a9f5b51@nixpkgs.nixlore.dev>
In-Reply-To: <8003@nixpkgs.nixlore.dev>
References: <8003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8003/commits/d1347a9f5b511e4643a1e30e2e7bb179b8ccbc3c
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/2.7/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/interpreters/python/2.7/default.nix b/pkgs/development/interpreters/python/2.7/default.nix
index 43f7739f0e03..3c29b89a052c 100644
--- a/pkgs/development/interpreters/python/2.7/default.nix
+++ b/pkgs/development/interpreters/python/2.7/default.nix
@@ -52,6 +52,10 @@ let
       ./2.7.3-no-libm.patch
     ];
 
+  postConfigure = if stdenv.isCygwin then ''
+    sed -i"" Makefile -e 's,PYTHONPATH="$(srcdir),PYTHONPATH="$(abs_srcdir),'
+  '' else null;
+
   preConfigure = ''
       # Purity.
       sed -i"" setup.py -e 's,/(usr|sw|opt|pkg),/no-such-path,'
@@ -84,7 +88,7 @@ let
     pythonVersion = majorVersion;
 
     inherit majorVersion version src patches buildInputs preConfigure
-            configureFlags;
+            postConfigure configureFlags;
 
     LDFLAGS = stdenv.lib.optionalString (!stdenv.isDarwin) "-lgcc_s";
     C_INCLUDE_PATH = concatStringsSep ":" (map (p: "${p}/include") buildInputs);
@@ -95,10 +99,6 @@ let
 
     setupHook = ./setup-hook.sh;
 
-    postConfigure = if stdenv.isCygwin then ''
-      sed -i"" Makefile -e 's,PYTHONPATH="$(srcdir),PYTHONPATH="$(abs_srcdir),'
-    '' else null;
-
     postInstall =
       ''
         # needed for some packages, especially packages that backport
