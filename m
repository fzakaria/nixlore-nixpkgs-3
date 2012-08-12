From: "Marc Weber" <marco-oweber@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix mingw cross builds by using older compiler.
Date: Sun, 12 Aug 2012 16:30:52 +0000
Message-ID: <97.patch.2ff2b44d8664@nixpkgs.nixlore.dev>
In-Reply-To: <97@nixpkgs.nixlore.dev>
References: <97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97/commits/2ff2b44d8664a7cb9804bc0061f4e5ca723aea33
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.6.3 causes .exe files to segfault
---
 pkgs/top-level/all-packages.nix  | 8 +++++++-
 pkgs/top-level/release-cross.nix | 2 ++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79bd75833174..5fe15ccd93e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1917,7 +1917,13 @@ let
       cross = assert crossSystem != null; crossSystem;
     });
 
-  gcc_realCross = gcc46_realCross;
+  gcc_realCross =
+    if crossSystem.config == "i686-pc-mingw32"
+    then 
+         # gcc46 targeting 32bit builds executables, but they segfault
+         # gcc45 which seems to work
+         gcc45_realCross
+    else gcc46_realCross;
 
   gccCrossStageStatic = let
       isMingw = (stdenv.cross.libc == "msvcrt");
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index a1af20acc77c..4d17e6050a76 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -150,6 +150,7 @@ let
       arch = "x86";
       libc = "msvcrt"; # This distinguishes the mingw (non posix) toolchain
       platform = {};
+      openssl.system = "mingw";
   };
 in {
   crossMingw32 = mapTestOnCross crossSystem {
@@ -173,6 +174,7 @@ let
       arch = "x86_64"; # Irrelevant
       libc = "msvcrt"; # This distinguishes the mingw (non posix) toolchain
       platform = {};
+      openssl.system = "mingw64";
   };
 in {
   crossMingwW64 = mapTestOnCross crossSystem {
