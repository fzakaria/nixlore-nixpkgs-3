From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] adv_cmds: add custom install phase
Date: Mon, 27 Jun 2016 01:44:17 +0000
Message-ID: <16540.patch.1ee8685ee73b@nixpkgs.nixlore.dev>
In-Reply-To: <16540@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540/commits/1ee8685ee73b8867810e9a309d106019f11be0f7
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/xcbuild/setup-hook.sh        |  4 +++-
 .../darwin/apple-source-releases/adv_cmds/xcode.nix | 13 +++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/xcbuild/setup-hook.sh b/pkgs/development/tools/xcbuild/setup-hook.sh
index 0d38e2466b0d..b0ae8dd6e8e2 100644
--- a/pkgs/development/tools/xcbuild/setup-hook.sh
+++ b/pkgs/development/tools/xcbuild/setup-hook.sh
@@ -21,7 +21,9 @@ xcbuildInstallPhase () {
 
 if [ -z "$dontUseXcbuild" ]; then
     buildPhase=xcbuildBuildPhase
-    installPhase=xcbuildInstallPhase
+    if [ -z "$installPhase" ]; then
+        installPhase=xcbuildInstallPhase
+    fi
 fi
 
 # if [ -d "*.xcodeproj" ]; then
diff --git a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix
index e5600f3962da..7857a59161c0 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/adv_cmds/xcode.nix
@@ -8,12 +8,25 @@ stdenv.mkDerivation {
     sha256 = "12gbv35i09aij9g90p6b3x2f3ramw43qcb2gjrg8lzkzmwvcyw9q";
   };
 
+  # remove pkill from build
   patchPhase = ''
     substituteInPlace adv_cmds.xcodeproj/project.pbxproj \
       --replace "FD201DC214369B4200906237 /* pkill.c in Sources */," ""
   '';
 
+  # temporary install phase until xcodebuild has "install" support
+  installPhase = ''
+    mkdir -p $out/bin/
+
+    for cmd in cap_mkdb finger fingerd gencat last locale lsvfs ps stty tabs tty whois
+    do
+      install adv_cmds-*/Build/Products/Release-*/$cmd $out/bin/$cmd
+    done
+  '';
+
   buildInputs = [ xcbuild libcxx ];
+
+  # temporary fix for iostream issue
   NIX_CFLAGS_COMPILE = stdenv.lib.optionalString stdenv.isDarwin "-I${libcxx}/include/c++/v1";
 
   meta = {
