From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] swift: minor change to use wrapper ld instead
Date: Wed, 25 Jan 2017 16:39:15 +0000
Message-ID: <22138.patch.7248e37825cb@nixpkgs.nixlore.dev>
In-Reply-To: <22138@nixpkgs.nixlore.dev>
References: <22138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22138/commits/7248e37825cbdd279231649f60b40702877c0fa1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swift/build-presets.ini | 2 +-
 pkgs/development/compilers/swift/default.nix       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/build-presets.ini b/pkgs/development/compilers/swift/build-presets.ini
index 706a5ae694b0..f27bb8b90d76 100644
--- a/pkgs/development/compilers/swift/build-presets.ini
+++ b/pkgs/development/compilers/swift/build-presets.ini
@@ -694,7 +694,7 @@ install-swiftpm
 install-xctest
 install-prefix=%(install_prefix)s
 swift-install-components=autolink-driver;compiler;clang-builtin-headers;stdlib;swift-remote-mirror;sdk-overlay;license
-llvm-install-components=clang;libclang;libclang-headers
+#llvm-install-components=clang;libclang;libclang-headers
 build-swift-static-stdlib
 build-swift-static-sdk-overlay
 build-swift-stdlib-unittest-extra
diff --git a/pkgs/development/compilers/swift/default.nix b/pkgs/development/compilers/swift/default.nix
index f85c51677adc..369f07ec9b42 100644
--- a/pkgs/development/compilers/swift/default.nix
+++ b/pkgs/development/compilers/swift/default.nix
@@ -232,7 +232,7 @@ stdenv.mkDerivation rec {
     paxmark pmr $out/bin/*
 
     # TODO: Use wrappers to get these on the PATH for swift tools, instead
-    ln -s ${clang}/bin/ld* $out/bin/
+    ln -s ${clang}/bin/* $out/bin/
     ln -s ${binutils}/bin/ar $out/bin/ar
   '';
 
