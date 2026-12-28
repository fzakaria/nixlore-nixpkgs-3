From: "Thom" <thom@nova.local>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doublecmd: fix drive mounting by using store paths for libudev and libudisks2
Date: Mon, 28 Dec 2026 18:40:11 +0000
Message-ID: <608607.patch.73b59f62c135@nixpkgs.nixlore.dev>
In-Reply-To: <608607@nixpkgs.nixlore.dev>
References: <608607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608607/commits/73b59f62c135d4492505ddac3dee577cc7689341
X-GitHub-Login: thomX75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially addresses #277556

Assisted-by: Claude (claude.ai) Sonnet 5.5
---
 pkgs/by-name/do/doublecmd/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/do/doublecmd/package.nix b/pkgs/by-name/do/doublecmd/package.nix
index 4eb0dfd64379..569bec6c0e11 100644
--- a/pkgs/by-name/do/doublecmd/package.nix
+++ b/pkgs/by-name/do/doublecmd/package.nix
@@ -11,6 +11,8 @@
   libsForQt5,
   lua5_5,
   libssh2,
+  systemdLibs,
+  udisks,
   replaceVars,
   writableTmpDirAsHomeHook,
 }:
@@ -64,6 +66,14 @@ stdenv.mkDerivation (finalAttrs: {
     patchShebangs build.sh install/${
       if stdenv.hostPlatform.isDarwin then "darwin" else "linux"
     }/install.sh
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    # libudev and libudisks2 are dlopen()ed, so they are not in DT_NEEDED and
+    # patchelf --shrink-rpath drops them from the rpath. Use store paths, like for libssh2.
+    substituteInPlace src/platform/unix/linux/uudev.pas \
+      --replace-fail "'libudev.so.%d'" "'${lib.getLib systemdLibs}/lib/libudev.so.%d'"
+    substituteInPlace src/platform/unix/linux/uudisks2.pas \
+      --replace-fail "'libudisks2.so.0'" "'${lib.getLib udisks}/lib/libudisks2.so.0'"
   '';
 
   buildPhase = ''
