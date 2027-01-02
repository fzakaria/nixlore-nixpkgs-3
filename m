From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "[staging-next] patchelf: revert to previous version temporarily in notable cases"
Date: Sat, 02 Jan 2027 07:00:53 +0000
Message-ID: <610461.patch.151cf47254f5@nixpkgs.nixlore.dev>
In-Reply-To: <610461@nixpkgs.nixlore.dev>
References: <610461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610461/commits/151cf47254f580bc204b7e30d139d63668562910
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gnat-bootstrap/default.nix      | 12 --------
 pkgs/stdenv/linux/make-bootstrap-tools.nix    | 29 +++++++------------
 2 files changed, 10 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
index 37a449231197..5ecd79240703 100644
--- a/pkgs/development/compilers/gnat-bootstrap/default.nix
+++ b/pkgs/development/compilers/gnat-bootstrap/default.nix
@@ -2,8 +2,6 @@
   stdenv,
   lib,
   autoPatchelfHook,
-  patchelf,
-  fetchurl,
   fetchzip,
   xz,
   ncurses5,
@@ -143,16 +141,6 @@ stdenv.mkDerivation (
       zlib
     ]
     ++ lib.optionals stdenv.buildPlatform.isLinux [
-      #FIXME: avoid pulling explicit patchelf after resolving https://github.com/NixOS/patchelf/pull/672
-      (patchelf.overrideAttrs (
-        finalAttrs: previousAttrs: {
-          version = "0.15.2";
-          src = fetchurl {
-            url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
-            hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
-          };
-        }
-      ))
       autoPatchelfHook
       glibc
     ]
diff --git a/pkgs/stdenv/linux/make-bootstrap-tools.nix b/pkgs/stdenv/linux/make-bootstrap-tools.nix
index 4f5a07b96b73..6a1507df734d 100644
--- a/pkgs/stdenv/linux/make-bootstrap-tools.nix
+++ b/pkgs/stdenv/linux/make-bootstrap-tools.nix
@@ -10,25 +10,16 @@ let
     libc
     ;
 
-  patchelf = pkgs.patchelf.overrideAttrs (
-    finalAttrs: previousAttrs: {
-      #FIXME: avoid version override after resolving https://github.com/NixOS/patchelf/pull/672
-      version = "0.15.2";
-      src = pkgs.fetchurl {
-        url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
-        hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
-      };
-
-      NIX_CFLAGS_COMPILE = (previousAttrs.NIX_CFLAGS_COMPILE or [ ]) ++ [
-        "-static-libgcc"
-        "-static-libstdc++"
-      ];
-      NIX_CFLAGS_LINK = (previousAttrs.NIX_CFLAGS_LINK or [ ]) ++ [
-        "-static-libgcc"
-        "-static-libstdc++"
-      ];
-    }
-  );
+  patchelf = pkgs.patchelf.overrideAttrs (previousAttrs: {
+    NIX_CFLAGS_COMPILE = (previousAttrs.NIX_CFLAGS_COMPILE or [ ]) ++ [
+      "-static-libgcc"
+      "-static-libstdc++"
+    ];
+    NIX_CFLAGS_LINK = (previousAttrs.NIX_CFLAGS_LINK or [ ]) ++ [
+      "-static-libgcc"
+      "-static-libstdc++"
+    ];
+  });
 in
 rec {
   coreutilsMinimal = pkgs.coreutils.override (args: {
