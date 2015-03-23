From: "Jordan Woehr" <jordanwoehr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Add Arch Linux Arm toolchains.
Date: Mon, 23 Mar 2015 17:43:40 +0000
Message-ID: <6952.patch.b19a81d418c0@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952/commits/b19a81d418c016706ab8ca375e78a52ba742ca41
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc-cross/armv5te/default.nix          | 12 ++++++++++++
 .../compilers/gcc-cross/armv6l/default.nix           | 12 ++++++++++++
 .../compilers/gcc-cross/armv7l/default.nix           | 12 ++++++++++++
 pkgs/top-level/all-packages.nix                      |  4 ++++
 4 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc-cross/armv5te/default.nix
 create mode 100644 pkgs/development/compilers/gcc-cross/armv6l/default.nix
 create mode 100644 pkgs/development/compilers/gcc-cross/armv7l/default.nix

diff --git a/pkgs/development/compilers/gcc-cross/armv5te/default.nix b/pkgs/development/compilers/gcc-cross/armv5te/default.nix
new file mode 100644
index 000000000000..1042dc1d5f00
--- /dev/null
+++ b/pkgs/development/compilers/gcc-cross/armv5te/default.nix
@@ -0,0 +1,12 @@
+{ pkgs }:
+let
+  ctng = import ../ctng-build.nix { inherit pkgs; };
+in
+ctng.mkCrossToolchain {
+  name = "armv5te-unknown-linux-gnueabi";
+  config = pkgs.fetchurl {
+    url = http://us.mirror.archlinuxarm.org/mirror/development/ct-ng/xtools-dotconfig-v5;
+    sha256 = "05vcgfih5xiy4wv87rg1hhpcw3shqda9kgnia275a9n7h90qkn43";
+  };
+  toolchainPrefix = "armv5te-linux-gnueabi";
+}
diff --git a/pkgs/development/compilers/gcc-cross/armv6l/default.nix b/pkgs/development/compilers/gcc-cross/armv6l/default.nix
new file mode 100644
index 000000000000..fa75d9f2c409
--- /dev/null
+++ b/pkgs/development/compilers/gcc-cross/armv6l/default.nix
@@ -0,0 +1,12 @@
+{ pkgs }:
+let
+  ctng = import ../ctng-build.nix { inherit pkgs; };
+in
+ctng.mkCrossToolchain {
+  name = "armv6l-unknown-linux-gnueabihf";
+  config = pkgs.fetchurl {
+    url = http://us.mirror.archlinuxarm.org/mirror/development/ct-ng/xtools-dotconfig-v6;
+    sha256 = "0flh16kd9wzpkak0zznj7n6jqnradhi1sik1iw2i3n8i1i684py3";
+  };
+  toolchainPrefix = "armv6l-linux-gnueabihf";
+}
diff --git a/pkgs/development/compilers/gcc-cross/armv7l/default.nix b/pkgs/development/compilers/gcc-cross/armv7l/default.nix
new file mode 100644
index 000000000000..c645397e9ce0
--- /dev/null
+++ b/pkgs/development/compilers/gcc-cross/armv7l/default.nix
@@ -0,0 +1,12 @@
+{ pkgs }:
+let
+  ctng = import ../ctng-build.nix { inherit pkgs; };
+in
+ctng.mkCrossToolchain {
+  name = "armv7l-unknown-linux-gnueabihf";
+  config = pkgs.fetchurl {
+    url = http://us.mirror.archlinuxarm.org/mirror/development/ct-ng/xtools-dotconfig-v7;
+    sha256 = "1nsgw1pf0jswwsw6lzf92l6ak6vjzf4jg8fgb5riy5wq30zr033b";
+  };
+  toolchainPrefix = "armv7l-linux-gnueabihf";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ba655bcc152..560029b88106 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3606,6 +3606,10 @@ let
   };
   gcc-arm-embedded = gcc-arm-embedded-4_9;
 
+  gcc-armv5te-unknown-linux-gnueabi = callPackage ../development/compilers/gcc-cross/armv5te { };
+  gcc-armv6l-unknown-linux-gnueabihf = callPackage ../development/compilers/gcc-cross/armv6l { };
+  gcc-armv7l-unknown-linux-gnueabihf = callPackage ../development/compilers/gcc-cross/armv7l { };
+
   gforth = callPackage ../development/compilers/gforth {};
 
   # Haskell and GHC
