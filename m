From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] WIP libsystem: Support cross compilation
Date: Thu, 20 Apr 2017 00:50:57 +0000
Message-ID: <25047.patch.1e7fa6aba702@nixpkgs.nixlore.dev>
In-Reply-To: <25047@nixpkgs.nixlore.dev>
References: <25047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25047/commits/1e7fa6aba70296ac8776b430219fa53912e413a9
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix                       |  3 ++
 pkgs/build-support/cc-wrapper/default.nix     |  2 +-
 .../Libsystem/default.nix                     | 43 +++++++++++--------
 pkgs/stdenv/cross/default.nix                 | 10 ++++-
 pkgs/top-level/all-packages.nix               | 14 +++++-
 5 files changed, 51 insertions(+), 21 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index c22c99561969..175c1ab31a94 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -28,6 +28,9 @@ rec {
         else if final.isLinux  then "glibc"
         # TODO(@Ericson2314) think more about other operating systems
         else                        "native/impure";
+      cc =
+        /**/ if final.isDarwin then "clang"
+        else                        "gcc";
     } // mapAttrs (n: v: v final.parsed) inspect.predicates
       // args;
   in final;
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 935e6fb6267c..d541979edabe 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -113,7 +113,7 @@ let
        if targetPlatform.system == "aarch64-linux"  then "ld-linux-aarch64.so.1" else
        if targetPlatform.system == "powerpc-linux"  then "ld.so.1" else
        if targetPlatform.system == "mips64el-linux" then "ld.so.1" else
-       if targetPlatform.system == "x86_64-darwin"  then "/usr/lib/dyld" else
+       if targetPlatform.isDarwin                   then "/usr/lib/dyld" else
        if stdenv.lib.hasSuffix "pc-gnu" targetPlatform.config then "ld.so.1" else
        builtins.trace
          "Don't know the name of the dynamic linker for platform ${targetPlatform.config}, so guessing instead."
diff --git a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
index e3583b3bf84a..23084249f338 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix
@@ -1,8 +1,15 @@
-{ stdenv, appleDerivation, cpio, bootstrap_cmds, xnu, Libc, Libm, libdispatch, cctools, Libinfo,
-  dyld, Csu, architecture, libclosure, CarbonHeaders, ncurses, CommonCrypto, copyfile,
-  removefile, libresolv, Libnotify, libplatform, libpthread, mDNSResponder, launchd, libutil, version }:
-
-appleDerivation rec {
+{ stdenv, buildPackages, appleDerivation, cpio, bootstrap_cmds, xnu, Libc, Libm, libdispatch, Libinfo
+, dyld, Csu, architecture, libclosure, CarbonHeaders, ncurses, CommonCrypto, copyfile
+, removefile, libresolv, Libnotify, libplatform, libpthread, mDNSResponder, launchd, libutil, version
+, hostPlatform
+}:
+
+let
+  inherit (stdenv) lib;
+  inherit (stdenv.lib.systems) parse;
+  inherit (buildPackages.darwin) cctools;
+
+in appleDerivation rec {
   phases = [ "unpackPhase" "installPhase" ];
 
   buildInputs = [ cpio ];
@@ -28,28 +35,28 @@ appleDerivation rec {
     cat <<EOF > $out/include/TargetConditionals.h
     #ifndef __TARGETCONDITIONALS__
     #define __TARGETCONDITIONALS__
-    #define TARGET_OS_MAC           1
-    #define TARGET_OS_WIN32         0
-    #define TARGET_OS_UNIX          0
+    #define TARGET_OS_MAC           ${if hostPlatform.isDarwin then "1" else "0"}
+    #define TARGET_OS_WIN32         ${if hostPlatform.isWindows then "1" else "0"}
+    #define TARGET_OS_UNIX          ${if hostPlatform.isLinux then "1" else "0"}
     #define TARGET_OS_EMBEDDED      0
     #define TARGET_OS_IPHONE        0
-    #define TARGET_IPHONE_SIMULATOR 0
-    #define TARGET_OS_LINUX         0
+    #define TARGET_IPHONE_SIMULATOR ${if hostPlatform.isiPhoneSimulator or false then "1" else "0"}
+    #define TARGET_OS_LINUX         ${if hostPlatform.isLinux then "1" else "0"}
 
     #define TARGET_CPU_PPC          0
     #define TARGET_CPU_PPC64        0
     #define TARGET_CPU_68K          0
-    #define TARGET_CPU_X86          0
-    #define TARGET_CPU_X86_64       1
-    #define TARGET_CPU_ARM          0
-    #define TARGET_CPU_MIPS         0
+    #define TARGET_CPU_X86          ${if hostPlatform.isi686 then "1" else "0"}
+    #define TARGET_CPU_X86_64       ${if hostPlatform.isx86_64 then "1" else "0"}
+    #define TARGET_CPU_ARM          ${if hostPlatform.isArm32 then "1" else "0"}
+    #define TARGET_CPU_MIPS         ${if hostPlatform.isMips then "1" else "0"}
     #define TARGET_CPU_SPARC        0
     #define TARGET_CPU_ALPHA        0
     #define TARGET_RT_MAC_CFM       0
-    #define TARGET_RT_MAC_MACHO     1
-    #define TARGET_RT_LITTLE_ENDIAN 1
-    #define TARGET_RT_BIG_ENDIAN    0
-    #define TARGET_RT_64_BIT        1
+    #define TARGET_RT_MAC_MACHO     ${if hostPlatform.isDarwin then "1" else "0"}
+    #define TARGET_RT_LITTLE_ENDIAN ${if hostPlatform.isLittleEndian then "1" else "0"}
+    #define TARGET_RT_BIG_ENDIAN    ${if hostPlatform.isBigEndian then "1" else "0"}
+    #define TARGET_RT_64_BIT        ${if hostPlatform.is64bit then "1" else "0"}
     #endif  /* __TARGETCONDITIONALS__ */
     EOF
 
diff --git a/pkgs/stdenv/cross/default.nix b/pkgs/stdenv/cross/default.nix
index 125c4300975a..c54294eec78f 100644
--- a/pkgs/stdenv/cross/default.nix
+++ b/pkgs/stdenv/cross/default.nix
@@ -38,7 +38,15 @@ in bootStages ++ [
       targetPlatform = crossSystem;
       cc = if crossSystem.useiOSCross or false
            then buildPackages.darwin.ios-cross
-           else buildPackages.gccCrossStageFinal;
+           else {
+             "gcc"   = buildPackages.gccCrossStageFinal;
+             "clang" = buildPackages.wrapCCCross {
+                name = ""; # not GCC, use default
+                libc = buildPackages.__targetPackages.darwin.Libsystem;
+                inherit (buildPackages.clang) cc;
+                inherit (buildPackages) binutils;
+              };
+           }.${crossSystem.cc};
     };
   })
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 209520097f04..6b888b260a21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7860,7 +7860,7 @@ with pkgs;
     /**/ if name == "glibc" then __targetPackages.glibcCross or glibcCross
     else if name == "uclibc" then uclibcCross
     else if name == "msvcrt" then __targetPackages.windows.mingw_w64 or windows.mingw_w64
-    else if name == "libSystem" then darwin.xcode
+    else if name == "libSystem" then __targetPackages.darwin.Libsystem or darwin.Libsystem
     else throw "Unknown libc";
 
   libcCross = assert targetPlatform != buildPlatform; libcCrossChooser targetPlatform.libc;
@@ -11672,6 +11672,18 @@ with pkgs;
     usr-include = callPackage ../os-specific/darwin/usr-include {};
 
     DarwinTools = callPackage ../os-specific/darwin/DarwinTools {};
+
+    ${if hostPlatform != buildPlatform then "Libsystem" else null} = apple-source-releases.override {
+      # The reasoning behind this is the same as glibcCross
+      stdenv = buildPackages.makeStdenvCross {
+        inherit (buildPackages.buildPackages) stdenv;
+        inherit buildPlatform hostPlatform targetPlatform;
+        cc = stdenv.cc.override {
+          libc = null;
+          noLibc = true;
+        };
+      };
+    };
   };
 
   devicemapper = lvm2;
