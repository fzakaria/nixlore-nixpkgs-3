From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libretro.{beetle-pce,bsnes,desmume,desmume2015,mgba}: fix build on darwin
Date: Sun, 27 Dec 2026 22:33:17 +0000
Message-ID: <608251.patch.9d558f1246b7@nixpkgs.nixlore.dev>
In-Reply-To: <608251@nixpkgs.nixlore.dev>
References: <608251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608251/commits/9d558f1246b7350ec8c76d67bb46db9201b7969a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix  | 9 +++++++++
 pkgs/by-name/li/libretroPackages/cores/bsnes.nix       | 6 ++++++
 pkgs/by-name/li/libretroPackages/cores/desmume.nix     | 6 ++++++
 pkgs/by-name/li/libretroPackages/cores/desmume2015.nix | 6 ++++++
 pkgs/by-name/li/libretroPackages/cores/mgba.nix        | 6 ++++++
 5 files changed, 33 insertions(+)

diff --git a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
index aace7a61fb9a..ff21d6cc5b4c 100644
--- a/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/beetle-pce.nix
@@ -14,8 +14,17 @@ mkLibretroCore {
     hash = "sha256-rlfs4xbIAnq0aXLaBAE4x1M2OUVv19Y4jF4JZOjvqv4=";
   };
 
+  # Use the deployment target of nixpkgs
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail '-mmacosx-version-min=10.7' ""
+  '';
+
   makefile = "Makefile";
 
+  # The bundled zlib defines fdopen to NULL on darwin
+  env.NIX_CFLAGS_COMPILE = "-Dfdopen=fdopen";
+
   meta = {
     description = "Port of Mednafen's PC Engine core to libretro";
     homepage = "https://github.com/libretro/beetle-pce-libretro";
diff --git a/pkgs/by-name/li/libretroPackages/cores/bsnes.nix b/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
index de7227ba0487..07bfe6860680 100644
--- a/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/bsnes.nix
@@ -14,6 +14,12 @@ mkLibretroCore {
     hash = "sha256-CKsTB8VWkhob/Ne3eOcQjyqPPcnZbZEDM1c9+dpFdsE=";
   };
 
+  # Use the deployment target of nixpkgs
+  postPatch = ''
+    substituteInPlace Makefile \
+      --replace-fail '-mmacosx-version-min=10.1' ""
+  '';
+
   makefile = "Makefile";
 
   meta = {
diff --git a/pkgs/by-name/li/libretroPackages/cores/desmume.nix b/pkgs/by-name/li/libretroPackages/cores/desmume.nix
index 55efa34ccbf8..78d41840c113 100644
--- a/pkgs/by-name/li/libretroPackages/cores/desmume.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/desmume.nix
@@ -19,6 +19,12 @@ mkLibretroCore {
     hash = "sha256-hewHELQM+snFUDEwhzOapZbhcv0oHv1s0QHjn/FpNWg=";
   };
 
+  # Use the deployment target of nixpkgs
+  postPatch = ''
+    substituteInPlace desmume/src/frontend/libretro/Makefile.libretro \
+      --replace-fail '-mmacosx-version-min=10.7' ""
+  '';
+
   extraBuildInputs = [
     libpcap
     libGLU
diff --git a/pkgs/by-name/li/libretroPackages/cores/desmume2015.nix b/pkgs/by-name/li/libretroPackages/cores/desmume2015.nix
index ab5339be8731..828d426e4f37 100644
--- a/pkgs/by-name/li/libretroPackages/cores/desmume2015.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/desmume2015.nix
@@ -19,6 +19,12 @@ mkLibretroCore {
     hash = "sha256-jkzUalzkrxNv3IfO3admuy5PwvOoMJ5RrJHE6T07oSE=";
   };
 
+  # Use the deployment target of nixpkgs
+  postPatch = ''
+    substituteInPlace desmume/Makefile.libretro \
+      --replace-fail '-mmacosx-version-min=10.2' ""
+  '';
+
   extraBuildInputs = [
     libpcap
     libGLU
diff --git a/pkgs/by-name/li/libretroPackages/cores/mgba.nix b/pkgs/by-name/li/libretroPackages/cores/mgba.nix
index 1e325c328de8..91227dae9bfa 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mgba.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mgba.nix
@@ -15,6 +15,12 @@ mkLibretroCore {
     hash = "sha256-/yo07LKkWrsW5YkskjX+iJC2wuGaixYZ8MN1wuBVO44=";
   };
 
+  # Use the deployment target of nixpkgs
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(CMAKE_OSX_DEPLOYMENT_TARGET "10.6")' ""
+  '';
+
   extraNativeBuildInputs = [ cmake ];
   cmakeFlags = [
     (lib.cmakeBool "LIBMGBA_ONLY" true)
