From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openloco: fix build on darwin
Date: Fri, 25 Dec 2026 19:55:55 +0000
Message-ID: <607356.patch.4c697572588a@nixpkgs.nixlore.dev>
In-Reply-To: <607356@nixpkgs.nixlore.dev>
References: <607356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607356/commits/4c697572588ad76b578fb31b94eeaa571f40d16e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/op/openloco/package.nix          | 12 +++++--
 .../op/openloco/version-without-game.patch    | 31 +++++++++++++++++++
 2 files changed, 40 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/op/openloco/version-without-game.patch

diff --git a/pkgs/by-name/op/openloco/package.nix b/pkgs/by-name/op/openloco/package.nix
index 0717da39e538..e005756ccec6 100644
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
diff --git a/pkgs/by-name/op/openloco/version-without-game.patch b/pkgs/by-name/op/openloco/version-without-game.patch
new file mode 100644
index 000000000000..0bf51dd34a9b
--- /dev/null
+++ b/pkgs/by-name/op/openloco/version-without-game.patch
@@ -0,0 +1,31 @@
+From 929fb58852f2ea7f4cf7b249f4cb1be10d1879cc Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Fri, 25 Dec 2026 13:05:58 -0300
+Subject: [PATCH] Print version and help without the Locomotion game files
+
+Assisted-by: Claude Code (claude-opus-5-6)
+---
+ src/App/src/Main.cpp | 7 ++++++-
+ 1 file changed, 6 insertions(+), 1 deletion(-)
+
+diff --git a/src/App/src/Main.cpp b/src/App/src/Main.cpp
+index 618774f5..af9de8dd 100644
+--- a/src/App/src/Main.cpp
++++ b/src/App/src/Main.cpp
+@@ -296,7 +296,12 @@ namespace OpenLoco
+             Config::get().locoInstallPath = options.locomotionDataPath.value();
+         }
+         Environment::setLocale();
+-        Environment::resolvePaths();
++
++        // Help and version do not need the Locomotion game files.
++        if (options.action != CommandLineAction::help && options.action != CommandLineAction::version)
++        {
++            Environment::resolvePaths();
++        }
+ 
+         auto ret = runCommandLineOnlyCommand(options);
+         if (ret)
+-- 
+2.56.1
+
