From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] mono: 5.8 -> 5.10
Date: Sat, 10 Mar 2018 00:12:24 +0000
Message-ID: <36711.patch.a2157ee2174d@nixpkgs.nixlore.dev>
In-Reply-To: <36711@nixpkgs.nixlore.dev>
References: <36711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36711/commits/a2157ee2174dfa4ce0c47e9ffc602fec3f213bbd
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No packages directly use 5.8, so I replace 5.8 with 5.10 as last
official stable version.
---
 pkgs/development/compilers/mono/5.10.nix | 8 ++++++++
 pkgs/development/compilers/mono/5.8.nix  | 8 --------
 pkgs/top-level/all-packages.nix          | 2 +-
 3 files changed, 9 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/compilers/mono/5.10.nix
 delete mode 100644 pkgs/development/compilers/mono/5.8.nix

diff --git a/pkgs/development/compilers/mono/5.10.nix b/pkgs/development/compilers/mono/5.10.nix
new file mode 100644
index 000000000000..35d4faf48f12
--- /dev/null
+++ b/pkgs/development/compilers/mono/5.10.nix
@@ -0,0 +1,8 @@
+{ stdenv, callPackage, Foundation, libobjc }:
+
+callPackage ./generic-cmake.nix (rec {
+  inherit Foundation libobjc;
+  version = "5.10.0.160";
+  sha256 = "1n7qr33rs8gsv4iigpl1yhdl5s7hgf9pb3vh12zzvd5z0hakwz8n";
+  enableParallelBuilding = false;
+})
diff --git a/pkgs/development/compilers/mono/5.8.nix b/pkgs/development/compilers/mono/5.8.nix
deleted file mode 100644
index 6db9e19807bb..000000000000
--- a/pkgs/development/compilers/mono/5.8.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{ stdenv, callPackage, Foundation, libobjc }:
-
-callPackage ./generic-cmake.nix (rec {
-  inherit Foundation libobjc;
-  version = "5.8.0.108";
-  sha256 = "177khb06dfll0pcncr84vvibni7f8m5fgb30ndgsdjk25xfcbmzc";
-  enableParallelBuilding = false;
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f464d3cb288..b4a1be99fa2c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6608,7 +6608,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   });
 
-  mono58 = lowPrio (callPackage ../development/compilers/mono/5.8.nix {
+  mono510 = lowPrio (callPackage ../development/compilers/mono/5.10.nix {
     inherit (darwin) libobjc;
     inherit (darwin.apple_sdk.frameworks) Foundation;
   });
