From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] separateDebugInfo: Assert Linux
Date: Sat, 31 Oct 2015 13:00:17 +0000
Message-ID: <10748.patch.fae61545e621@nixpkgs.nixlore.dev>
In-Reply-To: <10748@nixpkgs.nixlore.dev>
References: <10748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10748/commits/fae61545e621d0d40be14b4c555bec40794eadf1
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also remove some unintended setting of separateDebugInfo.

(cherry picked from commit 2a28bc669124190e28f7d62663eee9ce31759bc8)
---
 pkgs/applications/misc/hello/ex-2/default.nix         | 2 --
 pkgs/build-support/setup-hooks/separate-debug-info.sh | 1 -
 pkgs/stdenv/generic/default.nix                       | 2 +-
 pkgs/tools/package-management/nix/default.nix         | 2 --
 4 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/hello/ex-2/default.nix b/pkgs/applications/misc/hello/ex-2/default.nix
index bb91c90e2fcf..bf63df4d154e 100644
--- a/pkgs/applications/misc/hello/ex-2/default.nix
+++ b/pkgs/applications/misc/hello/ex-2/default.nix
@@ -10,8 +10,6 @@ stdenv.mkDerivation rec {
 
   doCheck = false;
 
-  separateDebugInfo = true;
-
   meta = {
     description = "A program that produces a familiar, friendly greeting";
     longDescription = ''
diff --git a/pkgs/build-support/setup-hooks/separate-debug-info.sh b/pkgs/build-support/setup-hooks/separate-debug-info.sh
index 636918992090..317f13beffdd 100644
--- a/pkgs/build-support/setup-hooks/separate-debug-info.sh
+++ b/pkgs/build-support/setup-hooks/separate-debug-info.sh
@@ -18,7 +18,6 @@ _separateDebugInfo() {
         # Skip non-ELF files.
         exec 10< "$i"
         read -n 4 -u 10 magic
-        if [[ "$magic" =~ ELF ]]; then echo FOO; fi
         exec 10<&-
 
         # Extract the Build ID. FIXME: there's probably a cleaner way.
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 778b3365b478..246ca3696d58 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -138,7 +138,7 @@ let
 
       outputs' =
         outputs ++
-        (if separateDebugInfo then [ "debug" ] else []);
+        (if separateDebugInfo then assert result.isLinux; [ "debug" ] else []);
 
       buildInputs' = buildInputs ++
         (if separateDebugInfo then [ ../../build-support/setup-hooks/separate-debug-info.sh ] else []);
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index c1556db56cb0..3ee544f8eacc 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -42,8 +42,6 @@ let
 
     doInstallCheck = false;
 
-    separateDebugInfo = true;
-
     crossAttrs = {
       postUnpack =
         '' export CPATH="${bzip2.crossDrv}/include"
