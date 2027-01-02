From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] busybox: fix udhcpc script when applet symlinks are disabled
Date: Sat, 02 Jan 2027 08:11:11 +0000
Message-ID: <610484.patch.ba3712135aa6@nixpkgs.nixlore.dev>
In-Reply-To: <610484@nixpkgs.nixlore.dev>
References: <610484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610484/commits/ba3712135aa630c5f2295b9f6fd12d32fac6d844
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With enableAppletSymlinks = false, $out/bin/logger and $out/bin/sh do not
exist, leaving default.script unable to log or execute on systems without
/bin/sh. Call the busybox applet directly for logger, point the shebang at
`busybox sh`, and drop passthru.shellPath since /bin/ash is not installed.

Fixes #387079.

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214 Free)
---
 pkgs/by-name/bu/busybox/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/busybox/package.nix b/pkgs/by-name/bu/busybox/package.nix
index 2e9720b66340..82585b240731 100644
--- a/pkgs/by-name/bu/busybox/package.nix
+++ b/pkgs/by-name/bu/busybox/package.nix
@@ -213,11 +213,17 @@ stdenv'.mkDerivation (finalAttrs: {
   postInstall = ''
     sed -e '
     1 a busybox() { '$out'/bin/busybox "$@"; }\
-    logger() { '$out'/bin/logger "$@"; }\
+    logger() { busybox logger "$@"; }\
     ' ${debianDispatcherScript} > ${outDispatchPath}
     sed -i 's|/sbin/resolvconf|"$(busybox which resolvconf)"|g' ${outDispatchPath}
     chmod 555 ${outDispatchPath}
     HOST_PATH=$out/bin patchShebangs --host ${outDispatchPath}
+    ${lib.optionalString (!enableAppletSymlinks) ''
+      sed -i "1s|^#!/bin/sh\$|#!$out/bin/busybox sh|" ${outDispatchPath}
+      test "$(head -n1 ${outDispatchPath})" = "#!$out/bin/busybox sh"
+      test "$(ls $out/bin)" = "busybox"
+    ''}
+    grep -q '^logger() { busybox logger ' ${outDispatchPath}
   '';
 
   strictDeps = true;
@@ -233,8 +239,6 @@ stdenv'.mkDerivation (finalAttrs: {
 
   doCheck = false; # Takes a while, requires extra dependencies
   passthru = {
-    shellPath = "/bin/ash";
-
     tests.withCheck = finalAttrs.finalPackage.overrideAttrs (_: {
       doCheck = true;
 
@@ -295,6 +299,9 @@ stdenv'.mkDerivation (finalAttrs: {
         popd
       '';
     });
+  }
+  // lib.optionalAttrs enableAppletSymlinks {
+    shellPath = "/bin/ash";
   };
 
   __structuredAttrs = true;
