From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] lib.systems: add mlibc as a libc option
Date: Sun, 05 Jan 2025 09:47:47 +0000
Message-ID: <371092.patch.7b1703988bee@nixpkgs.nixlore.dev>
In-Reply-To: <371092@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092/commits/7b1703988bee7434e5109ed1dce67964a42e4f57
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also sets preLibcHeaders to mlibc-headers.
---
 lib/systems/default.nix         |  5 ++++-
 lib/systems/examples.nix        | 11 +++++++++++
 lib/systems/inspect.nix         |  3 +++
 lib/systems/parse.nix           |  1 +
 pkgs/top-level/all-packages.nix |  4 ++++
 5 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index d83906ae8c99..ae4c41199c2e 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -186,6 +186,8 @@ let
             "relibc"
           else if final.isMusl then
             "musl"
+          else if final.isMlibc then
+            "mlibc"
           else if final.isPicolibc then
             "picolibc"
           else if final.isUClibc then
@@ -297,7 +299,8 @@ let
           (
             isAndroid
             || isGnu
-            || isMusl # Linux (allows multiple libcs)
+            || isMusl
+            || (isMlibc && isLinux) # Linux (allows multiple libcs)
             || isDarwin
             || isSunOS
             || isOpenBSD
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 727007bc13c7..c3d62b4002c8 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -145,6 +145,10 @@ rec {
     config = "aarch64-unknown-linux-musl";
   };
 
+  aarch64-linux-mlibc = {
+    config = "aarch64-unknown-linux-mlibc";
+  };
+
   gnu64 = {
     config = "x86_64-unknown-linux-gnu";
   };
@@ -159,6 +163,13 @@ rec {
     config = "i686-unknown-linux-musl";
   };
 
+  x86_64-linux-mlibc = {
+    config = "x86_64-unknown-linux-mlibc";
+  };
+  i686-linux-mlibc = {
+    config = "i686-unknown-linux-mlibc";
+  };
+
   riscv64 = riscv "64";
   riscv32 = riscv "32";
 
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index d5307dc7fa8d..f652334e0ec8 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -440,6 +440,9 @@ rec {
         muslabin32
         muslabi64
       ];
+    isMlibc = {
+      abi = abis.mlibc;
+    };
     isPicolibc = {
       abi = abis.picolibc;
     };
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index 0b0bfea69adb..eec961f28fab 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -751,6 +751,7 @@ rec {
     };
     musl = { };
 
+    mlibc = { };
     picolibc = { };
 
     uclibceabi = {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7982dd11c85..d85a9faa1bec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5096,6 +5096,8 @@ with pkgs;
       netbsd.headers
     else if libc == "cygwin" then
       cygwin.newlib-cygwin-headers
+    else if libc == "mlibc" then
+      mlibc-headers
     else
       null;
 
@@ -5128,6 +5130,8 @@ with pkgs;
       newlib-nano
     else if libc == "musl" then
       musl
+    else if libc == "mlibc" then
+      mlibc
     else if libc == "msvcrt" then
       if stdenv.hostPlatform.isMinGW then windows.mingw_w64 else windows.sdk
     else if libc == "ucrt" then
