From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openloco: fix build on darwin
Date: Fri, 25 Dec 2026 19:55:55 +0000
Message-ID: <607356.patch.6d0817a7ed48@nixpkgs.nixlore.dev>
In-Reply-To: <607356@nixpkgs.nixlore.dev>
References: <607356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607356/commits/6d0817a7ed484183a3c82c394d4a0c44ee514769
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/op/openloco/package.nix          | 18 +++++------
 .../op/openloco/version-without-game.patch    | 30 +++++++++++++++++++
 2 files changed, 39 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/op/openloco/version-without-game.patch

diff --git a/pkgs/by-name/op/openloco/package.nix b/pkgs/by-name/op/openloco/package.nix
index 0717da39e538..69506eaf627b 100644
--- a/pkgs/by-name/op/openloco/package.nix
+++ b/pkgs/by-name/op/openloco/package.nix
@@ -8,7 +8,7 @@
   libpng,
   libx11,
   libzip,
-  llvmPackages,
+  llvmPackages_22,
   makeBinaryWrapper,
   openal,
   pkg-config,
@@ -31,6 +31,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-efC2r79NFAwSnw7IRB2KsPBY99Yc07vs5mP5LIddsfY=";
   };
 
+  patches = [
+    # make --version work without the game files: https://github.com/OpenLoco/OpenLoco/pull/4160
+    ./version-without-game.patch
+  ];
+
   postPatch = ''
     # the upstream build process determines the version tag, branch
     # and commit hash from git; since we are not using a git checkout,
@@ -91,10 +96,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   # upstream builds with -fexperimental-library on darwin for std::execution::par.
   # The SDK's libc++ headers select the libdispatch PSTL backend, whose out-of-line
-  # parts live in libc++experimental.a, which nixpkgs does not ship for darwin
+  # parts live in libc++experimental.a, which nixpkgs does not ship for darwin.
+  # Keep the LLVM version in sync with darwin.libcxx, which provides the headers.
   preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
     $CXX -std=c++20 -fexperimental-library -O2 -c \
-      ${llvmPackages.libcxx.src}/libcxx/src/pstl/libdispatch.cpp -o "$NIX_BUILD_TOP/libdispatch.o"
+      ${llvmPackages_22.libcxx.src}/libcxx/src/pstl/libdispatch.cpp -o "$NIX_BUILD_TOP/libdispatch.o"
     $AR rcs "$NIX_BUILD_TOP/libc++experimental.a" "$NIX_BUILD_TOP/libdispatch.o"
     export NIX_LDFLAGS+=" -L$NIX_BUILD_TOP"
   '';
@@ -107,12 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
-  # the user directory under ~/Library is created on startup, even for --version,
-  # and Foundation ignores $HOME when resolving it
-  preInstallCheck = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    export CFFIXED_USER_HOME="$(mktemp -d)"
-  '';
-  versionCheckKeepEnvironment = lib.optionals stdenv.hostPlatform.isDarwin [ "CFFIXED_USER_HOME" ];
 
   passthru = {
     commit = "9850301";
diff --git a/pkgs/by-name/op/openloco/version-without-game.patch b/pkgs/by-name/op/openloco/version-without-game.patch
new file mode 100644
index 000000000000..081776a47932
--- /dev/null
+++ b/pkgs/by-name/op/openloco/version-without-game.patch
@@ -0,0 +1,30 @@
+From f50157da81a9c8116498f9273b72ca1600e2e18f Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Fri, 25 Dec 2026 13:05:58 -0300
+Subject: [PATCH] Print version and help without the Locomotion game files
+
+Assisted-by: Claude Code (claude-opus-5-6)
+---
+ src/App/src/Main.cpp | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/src/App/src/Main.cpp b/src/App/src/Main.cpp
+index 618774f5..4fa934b0 100644
+--- a/src/App/src/Main.cpp
++++ b/src/App/src/Main.cpp
+@@ -281,6 +281,12 @@ namespace OpenLoco
+     // 0x00406D13
+     static int main(CommandLineOptions&& options)
+     {
++        // These must work without the Locomotion game files or a user directory.
++        if (options.action == CommandLineAction::help || options.action == CommandLineAction::version)
++        {
++            return *runCommandLineOnlyCommand(options);
++        }
++
+         // Bootstrap the logging system.
+         Logging::initialize(options.logLevels);
+ 
+-- 
+2.56.1
+
