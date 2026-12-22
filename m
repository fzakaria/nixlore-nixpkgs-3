From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] androidndkPkgs: fix static and relocatable linking
Date: Tue, 22 Dec 2026 01:35:38 +0000
Message-ID: <605803.patch.d76ecf8f4bdc@nixpkgs.nixlore.dev>
In-Reply-To: <605803@nixpkgs.nixlore.dev>
References: <605803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605803/commits/d76ecf8f4bdcb1e48d5e0a6900412481962c3891
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang already enables PIE by default on Android. Passing -pie
unconditionally causes static executables to segfault at startup
and conflicts with -r during relocatable linking.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/development/androidndk-pkgs/androidndk-pkgs.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index b64af48446cb..9da3ae9d57a0 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -77,7 +77,6 @@ let
       stdenv.targetPlatform.androidSdkVersion
     else
       (throw "`androidSdkVersion` is not set during the importing of nixpkgs");
-  suffixSalt = lib.replaceStrings [ "-" "." ] [ "_" "_" ] stdenv.targetPlatform.config;
 
   # targetInfo.triple is what Google thinks the toolchain should be, this is a little
   # different from what we use. We make it four parts to conform with the existing
@@ -175,12 +174,8 @@ else
       bintools = binutils;
       libc = targetAndroidndkPkgs.libraries;
       extraBuildCommands = ''
-        # Android needs executables linked with -pie since version 5.0
-        # Use -fPIC for compilation, and link with -pie if no -shared flag used in ldflags
         echo "-target ${targetInfo.triple}${androidSdkVersion} -fPIC" >> $out/nix-support/cc-cflags
         echo "-z,noexecstack -z,relro -z,now -z,muldefs" >> $out/nix-support/cc-ldflags
-        echo 'expandResponseParams "$@"' >> $out/nix-support/add-flags.sh
-        echo 'if [[ ! (" ''${params[@]} " =~ " -shared ") && ! (" ''${params[@]} " =~ " -no-pie ") ]]; then NIX_LDFLAGS_${suffixSalt}+=" -pie"; fi' >> $out/nix-support/add-flags.sh
         echo "-Xclang -mnoexecstack" >> $out/nix-support/cc-cxxflags
         if [ ${targetInfo.triple} == arm-linux-androideabi ]; then
           # https://android.googlesource.com/platform/external/android-cmake/+/refs/heads/cmake-master-dev/android.toolchain.cmake
