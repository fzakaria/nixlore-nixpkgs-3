From: "Andrew Childs" <lorne@cons.org.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spidermonkey_68: fix build on armv7l
Date: Sat, 02 May 2020 04:40:16 +0000
Message-ID: <86532.patch.13286a1bfb48@nixpkgs.nixlore.dev>
In-Reply-To: <86532@nixpkgs.nixlore.dev>
References: <86532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86532/commits/13286a1bfb487a4644ac5e86f890a48502775fe1
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/spidermonkey/68.nix     |  7 +++++++
 .../interpreters/spidermonkey/bug-1526653.patch       | 11 +++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/interpreters/spidermonkey/bug-1526653.patch

diff --git a/pkgs/development/interpreters/spidermonkey/68.nix b/pkgs/development/interpreters/spidermonkey/68.nix
index cad1aabf3747..576c9e435908 100644
--- a/pkgs/development/interpreters/spidermonkey/68.nix
+++ b/pkgs/development/interpreters/spidermonkey/68.nix
@@ -17,6 +17,13 @@ in stdenv.mkDerivation rec {
   outputs = [ "out" "dev" ];
   setOutputFlags = false; # Configure script only understands --includedir
 
+  patches = optionals stdenv.isAarch32 [
+    # Firefox only supports Android on armv7. Systems that use glibc won't
+    # compile without disabling this feature that relies on an Android header.
+    # https://bugzilla.mozilla.org/show_bug.cgi?id=1526653
+    ./bug-1526653.patch
+  ];
+
   nativeBuildInputs = [
     autoconf213
     pkgconfig
diff --git a/pkgs/development/interpreters/spidermonkey/bug-1526653.patch b/pkgs/development/interpreters/spidermonkey/bug-1526653.patch
new file mode 100644
index 000000000000..0427548a5369
--- /dev/null
+++ b/pkgs/development/interpreters/spidermonkey/bug-1526653.patch
@@ -0,0 +1,11 @@
+--- firefox-68.4.2/js/src/wasm/WasmSignalHandlers.cpp.orig	2020-04-30 06:35:16.243047468 +0900
++++ firefox-68.4.2/js/src/wasm/WasmSignalHandlers.cpp	2020-04-30 06:35:44.110598805 +0900
+@@ -243,7 +243,7 @@
+ // If you run into compile problems on a tier-3 platform, you can disable the
+ // emulation here.
+ 
+-#if defined(__linux__) && defined(__arm__)
++#if 0
+ #  define WASM_EMULATE_ARM_UNALIGNED_FP_ACCESS
+ #endif
+ 
