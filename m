From: "Long Huynh Huu" <long@putputlaw.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] tracy: use system usearch
Date: Fri, 20 Nov 2026 15:06:57 +0000
Message-ID: <590887.patch.91578d08e9e7@nixpkgs.nixlore.dev>
In-Reply-To: <590887@nixpkgs.nixlore.dev>
References: <590887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590887/commits/91578d08e9e76cee9fa718123b6eca2d71971cc3
X-GitHub-Login: cornservant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120150657.aQySpr21S4LeDMFDumIqjfaZi4g8I78kQvy59pI_g14@z>

---
 pkgs/by-name/tr/tracy/package-versions.nix    |  3 ++
 pkgs/by-name/tr/tracy/package.nix             |  2 ++
 .../tracy/tracy-0.14-use-system-usearch.patch | 30 +++++++++++++++++++
 pkgs/by-name/tr/tracy/tracy-0.14.nix          | 13 ++++----
 .../tracy/tracy-0.15-use-system-usearch.patch | 30 +++++++++++++++++++
 pkgs/by-name/tr/tracy/tracy-0.15.nix          | 11 ++-----
 6 files changed, 73 insertions(+), 16 deletions(-)
 create mode 100644 pkgs/by-name/tr/tracy/tracy-0.14-use-system-usearch.patch
 create mode 100644 pkgs/by-name/tr/tracy/tracy-0.15-use-system-usearch.patch

diff --git a/pkgs/by-name/tr/tracy/package-versions.nix b/pkgs/by-name/tr/tracy/package-versions.nix
index a2c0e28b1826..adecab197bc6 100644
--- a/pkgs/by-name/tr/tracy/package-versions.nix
+++ b/pkgs/by-name/tr/tracy/package-versions.nix
@@ -34,6 +34,7 @@
   html-tidy,
   python3,
   pandoc,
+  usearch,
 }:
 
 assert withGtkFileSelector -> stdenv.hostPlatform.isLinux;
@@ -225,6 +226,7 @@ rec {
         zstd
         nlohmann_json
         html-tidy
+        usearch
         ;
     }
   );
@@ -241,6 +243,7 @@ rec {
         html-tidy
         python3
         pandoc
+        usearch
         ;
     }
   );
diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
index b4cdf9da1694..d72dd84321d8 100644
--- a/pkgs/by-name/tr/tracy/package.nix
+++ b/pkgs/by-name/tr/tracy/package.nix
@@ -34,6 +34,7 @@
   html-tidy,
   python3,
   pandoc,
+  usearch,
 }:
 
 (import ./package-versions.nix {
@@ -73,5 +74,6 @@
     html-tidy
     python3
     pandoc
+    usearch
     ;
 }).tracy_latest
diff --git a/pkgs/by-name/tr/tracy/tracy-0.14-use-system-usearch.patch b/pkgs/by-name/tr/tracy/tracy-0.14-use-system-usearch.patch
new file mode 100644
index 000000000000..4ef1e85657ef
--- /dev/null
+++ b/pkgs/by-name/tr/tracy/tracy-0.14-use-system-usearch.patch
@@ -0,0 +1,30 @@
+From 070a7055fe854e7cde360190cb2bfd844710a806 Mon Sep 17 00:00:00 2001
+From: Long Huynh Huu <long@putputlaw.de>
+Date: Mon, 30 Nov 2026 16:25:20 +0100
+Subject: [PATCH] use system usearch
+
+---
+ cmake/vendor.cmake | 7 +------
+ 1 file changed, 1 insertion(+), 6 deletions(-)
+
+diff --git a/cmake/vendor.cmake b/cmake/vendor.cmake
+index d0083f57..904c79e8 100644
+--- a/cmake/vendor.cmake
++++ b/cmake/vendor.cmake
+@@ -282,12 +282,7 @@ if(VENDOR_GUI)
+ 
+         # usearch
+ 
+-        CPMAddPackage(
+-            NAME usearch
+-            GITHUB_REPOSITORY unum-cloud/usearch
+-            GIT_TAG v2.26.0
+-            EXCLUDE_FROM_ALL TRUE
+-        )
++        add_library(usearch INTERFACE)
+ 
+         # pugixml
+ 
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/tr/tracy/tracy-0.14.nix b/pkgs/by-name/tr/tracy/tracy-0.14.nix
index a9d60cc6a144..25393272a0a3 100644
--- a/pkgs/by-name/tr/tracy/tracy-0.14.nix
+++ b/pkgs/by-name/tr/tracy/tracy-0.14.nix
@@ -6,16 +6,21 @@
   zstd,
   nlohmann_json,
   html-tidy,
+  usearch,
 }:
 {
   version = "0.14.1";
   srcHash = "sha256-vcLI9jb7eYcR162LgBQ2P4A0oiZuYRfYRQiDhlAk5TI=";
+  patches = [
+    ./tracy-0.14-use-system-usearch.patch
+  ];
   extraBuildInputs = [
     pugixml
     curl
     zstd
     nlohmann_json
     html-tidy
+    usearch
   ];
   cpmSrcs = [
     (fetchFromGitHub {
@@ -69,13 +74,5 @@
       rev = "v0.5.2";
       hash = "sha256-dIaNfQ/znpAdg0/vhVNTfoaG7c8eFrdDTI0QDHcghXU=";
     })
-    (fetchFromGitHub {
-      name = "usearch";
-      owner = "unum-cloud";
-      repo = "usearch";
-      rev = "v2.26.0";
-      fetchSubmodules = true;
-      hash = "sha256-FsU/e8Aq+ARWV94c8MNJPL/edkde1Lj0cA3dOVrrm/0=";
-    })
   ];
 }
diff --git a/pkgs/by-name/tr/tracy/tracy-0.15-use-system-usearch.patch b/pkgs/by-name/tr/tracy/tracy-0.15-use-system-usearch.patch
new file mode 100644
index 000000000000..7880d472c91c
--- /dev/null
+++ b/pkgs/by-name/tr/tracy/tracy-0.15-use-system-usearch.patch
@@ -0,0 +1,30 @@
+From a05ad8b64e06c1eabceb1a3e123e95180de10cc4 Mon Sep 17 00:00:00 2001
+From: Long Huynh Huu <long@putputlaw.de>
+Date: Mon, 30 Nov 2026 16:25:20 +0100
+Subject: [PATCH] use system usearch
+
+---
+ cmake/vendor.cmake | 7 +------
+ 1 file changed, 1 insertion(+), 6 deletions(-)
+
+diff --git a/cmake/vendor.cmake b/cmake/vendor.cmake
+index 5aa222eb..74a8fc11 100644
+--- a/cmake/vendor.cmake
++++ b/cmake/vendor.cmake
+@@ -282,12 +282,7 @@ if(VENDOR_GUI)
+ 
+         # usearch
+ 
+-        CPMAddPackage(
+-            NAME usearch
+-            GITHUB_REPOSITORY unum-cloud/usearch
+-            GIT_TAG v2.26.4
+-            EXCLUDE_FROM_ALL TRUE
+-        )
++        add_library(usearch INTERFACE)
+ 
+         # pugixml
+ 
+-- 
+2.56.1
+
diff --git a/pkgs/by-name/tr/tracy/tracy-0.15.nix b/pkgs/by-name/tr/tracy/tracy-0.15.nix
index 266c912e17af..3398ab411c08 100644
--- a/pkgs/by-name/tr/tracy/tracy-0.15.nix
+++ b/pkgs/by-name/tr/tracy/tracy-0.15.nix
@@ -8,12 +8,14 @@
   html-tidy,
   python3,
   pandoc,
+  usearch,
 }:
 {
   version = "0.15.0";
   srcHash = "sha256-Jzlw1wXNQ/pYhIK+jN47SGCMPftdH4QoDrmh36++VXE=";
   patches = [
     ./allow-any-pandoc-version.patch
+    ./tracy-0.15-use-system-usearch.patch
   ];
   extraNativeBuildInputs = [
     python3
@@ -25,6 +27,7 @@
     zstd
     nlohmann_json
     html-tidy
+    usearch
   ];
   cpmSrcs = [
     (fetchFromGitHub {
@@ -78,13 +81,5 @@
       rev = "v0.5.2";
       hash = "sha256-dIaNfQ/znpAdg0/vhVNTfoaG7c8eFrdDTI0QDHcghXU=";
     })
-    (fetchFromGitHub {
-      name = "usearch";
-      owner = "unum-cloud";
-      repo = "usearch";
-      rev = "v2.26.4";
-      fetchSubmodules = true;
-      hash = "sha256-yKVe/LktTLxRvMHGKHw9Qr2EhYTlw440AT0rehUl9zU=";
-    })
   ];
 }
