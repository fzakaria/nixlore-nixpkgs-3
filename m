From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdvdcss: 1.5.0 -> 1.6.0
Date: Sun, 13 Dec 2026 03:26:13 +0000
Message-ID: <601658.patch.513742374521@nixpkgs.nixlore.dev>
In-Reply-To: <601658@nixpkgs.nixlore.dev>
References: <601658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601658/commits/51374237452102f494bc26568ee4b95e7bdf8129
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Improve pkg-config checks, fix licensing and adopt the package.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/li/libdvdcss/package.nix | 28 ++++++++++++++++++---------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libdvdcss/package.nix b/pkgs/by-name/li/libdvdcss/package.nix
index 99ca597cf859..8afaedab2aad 100644
--- a/pkgs/by-name/li/libdvdcss/package.nix
+++ b/pkgs/by-name/li/libdvdcss/package.nix
@@ -4,37 +4,47 @@
   fetchFromGitLab,
   meson,
   ninja,
-  testers,
+  pkgConfigCheckHook,
+  validatePkgConfig,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdvdcss";
-  version = "1.5.0";
+  version = "1.6.0";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
     repo = "libdvdcss";
     tag = finalAttrs.version;
-    hash = "sha256-xQWfAfxqsaLZN0HMozsqY5mSIO9KvZ5RAb4bj/f6WWo=";
+    hash = "sha256-DVIdVIchE6NqKBfYkOsQY62TO5bOwL8q2EFRBmHI1Js=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
+    validatePkgConfig
   ];
 
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
   strictDeps = true;
   __structuredAttrs = true;
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "libdvdcss" ];
+
   meta = {
-    homepage = "http://www.videolan.org/developers/libdvdcss.html";
-    changelog = "https://code.videolan.org/videolan/libdvdcss/blob/${finalAttrs.src.tag}/NEWS";
     description = "Library for decrypting DVDs";
-    license = lib.licenses.gpl2;
+    homepage = "https://www.videolan.org/developers/libdvdcss.html";
+    changelog = "https://code.videolan.org/videolan/libdvdcss/-/blob/${finalAttrs.src.tag}/NEWS";
+    license =
+      with lib.licenses;
+      AND [
+        gpl2Plus
+        lgpl21Plus # dvdcss/version.h
+      ];
+    maintainers = with lib.maintainers; [ iamanaws ];
     platforms = lib.platforms.unix;
-    pkgConfigModules = [ "libdvdcss" ];
+    inherit (finalAttrs) pkgConfigModules;
   };
 })
