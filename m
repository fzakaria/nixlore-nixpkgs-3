From: "comonad" <comonad@a-stable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] openjdk27: init at 27.0.1.1+4
Date: Thu, 26 Nov 2026 14:42:00 +0000
Message-ID: <593662.patch.cca5342cf5ab@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/cca5342cf5ab351f66de6c8c686d3cfab3f2acbf
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144200.OI9kqh-eAn3DoDRcP8nr5lZEr042Yi6RjrcdIxet7II@z>

---
 .../openjdk/27/patches/fix-java-home.patch    | 13 +++++++++++
 .../27/patches/increase-javadoc-heap.patch    | 11 ++++++++++
 .../27/patches/swing-use-gtk-jdk27.patch      | 22 +++++++++++++++++++
 .../compilers/openjdk/27/source.json          |  6 +++++
 .../development/compilers/openjdk/generic.nix | 14 ++++++++++--
 .../development/compilers/openjdk/patches.nix | 11 ++++++++++
 pkgs/top-level/all-packages.nix               | 14 ++++++++++++
 pkgs/top-level/java-packages.nix              |  1 +
 8 files changed, 90 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/openjdk/27/patches/fix-java-home.patch
 create mode 100644 pkgs/development/compilers/openjdk/27/patches/increase-javadoc-heap.patch
 create mode 100644 pkgs/development/compilers/openjdk/27/patches/swing-use-gtk-jdk27.patch
 create mode 100644 pkgs/development/compilers/openjdk/27/source.json

diff --git a/pkgs/development/compilers/openjdk/27/patches/fix-java-home.patch b/pkgs/development/compilers/openjdk/27/patches/fix-java-home.patch
new file mode 100644
index 000000000000..fd651a6e093e
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/27/patches/fix-java-home.patch
@@ -0,0 +1,13 @@
+--- a/src/hotspot/os/posix/os_posix.cpp
++++ b/src/hotspot/os/posix/os_posix.cpp
+@@ -1151,9 +1151,7 @@
+ #endif // AIX
+   char* rp = nullptr;
+   if (fname[0] != '\0') {
+-    rp = os::realpath(fname, buf, buflen);
+-  }
+-  if (rp == nullptr) {
++    snprintf(buf, buflen, "%s", fname);
+     return;
+   }
+ 
diff --git a/pkgs/development/compilers/openjdk/27/patches/increase-javadoc-heap.patch b/pkgs/development/compilers/openjdk/27/patches/increase-javadoc-heap.patch
new file mode 100644
index 000000000000..e2b0f59b3e92
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/27/patches/increase-javadoc-heap.patch
@@ -0,0 +1,11 @@
+--- a/make/Docs.gmk
++++ b/make/Docs.gmk
+@@ -291,7 +291,7 @@
+   $1_INDIRECT_EXPORTS := $$(call FindTransitiveIndirectDepsForModules, $$($1_MODULES))
+   $1_ALL_MODULES := $$(sort $$($1_MODULES) $$($1_INDIRECT_EXPORTS))
+ 
+-  $1_JAVA_ARGS := -Dextlink.spec.version=$$(VERSION_SPECIFICATION)
++  $1_JAVA_ARGS := -Dextlink.spec.version=$$(VERSION_SPECIFICATION) -Xmx1G
+ 
+   ifeq ($$(ENABLE_FULL_DOCS), true)
+     $1_SEALED_GRAPHS_DIR := $$(SUPPORT_OUTPUTDIR)/docs/$1-sealed-graphs
diff --git a/pkgs/development/compilers/openjdk/27/patches/swing-use-gtk-jdk27.patch b/pkgs/development/compilers/openjdk/27/patches/swing-use-gtk-jdk27.patch
new file mode 100644
index 000000000000..0e0d27443635
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/27/patches/swing-use-gtk-jdk27.patch
@@ -0,0 +1,22 @@
+--- a/src/java.desktop/share/classes/javax/swing/UIManager.java
++++ b/src/java.desktop/share/classes/javax/swing/UIManager.java
+@@ -684,9 +684,8 @@
+             Toolkit toolkit = Toolkit.getDefaultToolkit();
+             if (toolkit instanceof SunToolkit) {
+                 SunToolkit suntk = (SunToolkit)toolkit;
+-                String desktop = suntk.getDesktop();
+                 boolean gtkAvailable = suntk.isNativeGTKAvailable();
+-                if ("gnome".equals(desktop) && gtkAvailable) {
++                if (gtkAvailable) {
+                     return "com.sun.java.swing.plaf.gtk.GTKLookAndFeel";
+                 }
+             }
+@@ -1398,7 +1397,7 @@
+             return;
+         }
+ 
+-        String lafName = getCrossPlatformLookAndFeelClassName();
++        String lafName = getSystemLookAndFeelClassName();
+         lafName = swingProps.getProperty(defaultLAFKey, lafName);
+ 
+         try {
diff --git a/pkgs/development/compilers/openjdk/27/source.json b/pkgs/development/compilers/openjdk/27/source.json
new file mode 100644
index 000000000000..a5da62a1baf3
--- /dev/null
+++ b/pkgs/development/compilers/openjdk/27/source.json
@@ -0,0 +1,6 @@
+{
+  "hash": "sha256-U0Gf0wK19BRFA3DEEreEFLScZpJv2l3YDgEkD131vZY=",
+  "owner": "openjdk",
+  "repo": "jdk27u",
+  "rev": "refs/tags/jdk-27.0.1.1+4"
+}
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 4150e4a08e2a..d72c3d51c3da 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -91,6 +91,7 @@ let
   atLeast21 = atLeast "21";
   atLeast23 = atLeast "23";
   atLeast25 = atLeast "25";
+  atLeast27 = atLeast "27";
 
   allPatches = import ./patches.nix { inherit fetchurl fetchpatch; };
 
@@ -137,10 +138,14 @@ let
   isNativeBuild = stdenv.buildPlatform == stdenv.hostPlatform;
 
   supportedPlatforms = [
-    "i686-linux"
     "x86_64-linux"
     "aarch64-linux"
   ]
+  # JEP 503 (first appeared in OpenJDK 25) has removed 32-bit x86 support.
+  # Ref: https://openjdk.org/jeps/503
+  ++ lib.optionals (!atLeast25) [
+    "i686-linux"
+  ]
   ++ lib.optionals atLeast11 [
     "armv7l-linux"
     "armv6l-linux"
@@ -196,7 +201,12 @@ stdenv.mkDerivation (finalAttrs: {
     patchesForVersion
     ++ lib.optionals (!headless && enableGtk) [
       (
-        if atLeast17 then ./17/patches/swing-use-gtk-jdk13.patch else ./11/patches/swing-use-gtk-jdk10.patch
+        if atLeast27 then
+          ./27/patches/swing-use-gtk-jdk27.patch
+        else if atLeast17 then
+          ./17/patches/swing-use-gtk-jdk13.patch
+        else
+          ./11/patches/swing-use-gtk-jdk10.patch
       )
     ];
 
diff --git a/pkgs/development/compilers/openjdk/patches.nix b/pkgs/development/compilers/openjdk/patches.nix
index 6356c4b80b9f..c7f6c7ae69ff 100644
--- a/pkgs/development/compilers/openjdk/patches.nix
+++ b/pkgs/development/compilers/openjdk/patches.nix
@@ -14,8 +14,13 @@
 # # `before`: The patch applies to versions before this number(EXCLUSIVE, so "8" is versions before 8)
 {
   "fix-java-home.patch" = [
+    {
+      atLeast = "27";
+      path = ./27;
+    }
     {
       atLeast = "25";
+      before = "27";
       path = ./25;
     }
     {
@@ -61,8 +66,13 @@
     }
   ];
   "increase-javadoc-heap.patch" = [
+    {
+      atLeast = "27";
+      path = ./27;
+    }
     {
       atLeast = "17";
+      before = "27";
       path = ./17;
     }
     {
@@ -120,6 +130,7 @@
   "make-4.4.1.patch" = [
     {
       atLeast = "25";
+      before = "27";
       path = ./25;
     }
     {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 903cd366aef4..294d23ee8f71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3426,6 +3426,11 @@ with pkgs;
   jdk25 = openjdk25;
   jdk25_headless = openjdk25_headless;
 
+  openjdk27 = javaPackages.compiler.openjdk27;
+  openjdk27_headless = javaPackages.compiler.openjdk27.headless;
+  jdk27 = openjdk27;
+  jdk27_headless = openjdk27_headless;
+
   # default JDK
   jdk = jdk21;
   jdk_headless = jdk21_headless;
@@ -3458,6 +3463,14 @@ with pkgs;
         jdk = jdk25;
         jdkOnBuild = buildPackages.jdk25;
       };
+      jre27_minimal =
+        (callPackage ../development/compilers/openjdk/jre.nix {
+          jdk = jdk27;
+          jdkOnBuild = buildPackages.jdk27;
+        }).overrideAttrs
+          {
+            __structuredAttrs = true;
+          };
       jre_minimal = callPackage ../development/compilers/openjdk/jre.nix {
         jdkOnBuild = buildPackages.jdk;
       };
@@ -3466,6 +3479,7 @@ with pkgs;
     jre17_minimal
     jre21_minimal
     jre25_minimal
+    jre27_minimal
     jre_minimal
     ;
 
diff --git a/pkgs/top-level/java-packages.nix b/pkgs/top-level/java-packages.nix
index 338c9c7e57c7..258f752ec67b 100644
--- a/pkgs/top-level/java-packages.nix
+++ b/pkgs/top-level/java-packages.nix
@@ -67,6 +67,7 @@ in
       openjdk17 = mkOpenjdk "17";
       openjdk21 = mkOpenjdk "21";
       openjdk25 = mkOpenjdk "25";
+      openjdk27 = mkOpenjdk "27";
 
       # Legacy aliases
       openjdk8-bootstrap = temurin-bin.jdk-8;
