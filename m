From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libaacs: 0.11.1 -> 0.12.0
Date: Sun, 13 Dec 2026 07:48:12 +0000
Message-ID: <601732.patch.89a1826f41cd@nixpkgs.nixlore.dev>
In-Reply-To: <601732@nixpkgs.nixlore.dev>
References: <601732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601732/commits/89a1826f41cdf1300a68332442c883678de23eb2
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix static linking, add tests, correct licensing and adopt

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libaacs/package.nix | 85 ++++++++++++++++++++---------
 1 file changed, 59 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/li/libaacs/package.nix b/pkgs/by-name/li/libaacs/package.nix
index 832b3df0f2a2..13164f7290b6 100644
--- a/pkgs/by-name/li/libaacs/package.nix
+++ b/pkgs/by-name/li/libaacs/package.nix
@@ -1,52 +1,85 @@
 {
   lib,
   stdenv,
-  fetchurl,
-  libgcrypt,
-  libgpg-error,
+  fetchFromGitLab,
+  autoreconfHook,
   bison,
   flex,
+  pkg-config,
+  pkgConfigCheckHook,
+  validatePkgConfig,
+  libgcrypt,
+  libgpg-error,
+  libudfread,
+  runCommandCC,
 }:
 
-# library that allows libbluray to play AACS protected bluray disks
-# libaacs does not infringe DRM's right or copyright. See the legal page of the website for more info.
-
-# Info on how to use / obtain aacs keys:
-# http://vlc-bluray.whoknowsmy.name/
-# https://wiki.archlinux.org/index.php/BluRay
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "libaacs";
-  version = "0.11.1";
+  version = "0.12.0";
 
-  src = fetchurl {
-    url = "https://get.videolan.org/libaacs/${finalAttrs.version}/libaacs-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-qIqg6+TJinf3rv/ZKrPvZKxUjGuCLoJIqLkmclvqCjk=";
+  src = fetchFromGitLab {
+    domain = "code.videolan.org";
+    owner = "videolan";
+    repo = "libaacs";
+    tag = finalAttrs.version;
+    hash = "sha256-ZUr8cqUx5yePXY87HUH8MlucClvXU9y/sn51SI8CuyM=";
   };
 
-  buildInputs = [
-    libgcrypt
-    libgpg-error
-  ];
-
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
+    autoreconfHook
     bison
     flex
+    pkg-config
+    validatePkgConfig
   ];
 
-  configureFlags = [
-    "--with-libgcrypt-prefix=${lib.getDev libgcrypt}"
-    "--with-libgpg-error-prefix=${lib.getDev libgpg-error}"
+  buildInputs = [
+    libgcrypt
+    libgpg-error
+    libudfread
   ];
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isStatic ''
+    echo "Requires.private: libgcrypt gpg-error" >> src/libaacs.pc.in
+  '';
+
+  enableParallelBuilding = true;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "libaacs" ];
+
+  passthru.tests.link =
+    runCommandCC "libaacs-link-test"
+      {
+        nativeBuildInputs = [ pkg-config ];
+        buildInputs = [ finalAttrs.finalPackage ];
+      }
+      ''
+        $CC -x c - -o "$out" $($PKG_CONFIG --cflags --libs libaacs) <<'EOF'
+        #include <libaacs/aacs.h>
+        int main(void) {
+          AACS *aacs = aacs_init();
+          if (!aacs) return 1;
+          aacs_close(aacs);
+          return 0;
+        }
+        EOF
+        ${lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''"$out"''}
+      '';
+
   meta = {
+    description = "Library for playing AACS-protected Blu-ray discs";
     homepage = "https://www.videolan.org/developers/libaacs.html";
-    description = "Library to access AACS protected Blu-Ray disks";
+    changelog = "https://code.videolan.org/videolan/libaacs/-/blob/${finalAttrs.src.tag}/ChangeLog";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ iamanaws ];
     mainProgram = "aacs_info";
-    license = lib.licenses.lgpl21;
-    maintainers = [ ];
-    platforms = with lib.platforms; unix;
+    platforms = lib.platforms.unix;
+    inherit (finalAttrs) pkgConfigModules;
   };
 })
