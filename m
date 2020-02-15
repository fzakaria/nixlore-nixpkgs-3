From: "Marcus Engvall" <marcus.engvall@engvall.company>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nanod: init at 20.0
Date: Sat, 15 Feb 2020 03:42:41 +0000
Message-ID: <80161.patch.0e3e6f5507c5@nixpkgs.nixlore.dev>
In-Reply-To: <80161@nixpkgs.nixlore.dev>
References: <80161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80161/commits/0e3e6f5507c584621529a849a6e1b587564c2707
X-GitHub-Login: qasaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the node software that is used to participate in the Nano
cryptocurrency network.
---
 maintainers/maintainer-list.nix               | 10 ++++
 .../blockchains/nanod/CMakeLists.txt.patch    | 13 +++++
 .../blockchains/nanod/default.nix             | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++
 4 files changed, 81 insertions(+)
 create mode 100644 pkgs/applications/blockchains/nanod/CMakeLists.txt.patch
 create mode 100644 pkgs/applications/blockchains/nanod/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8d5447654eef..6291f925f70a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5797,6 +5797,16 @@
     githubId = 4579165;
     name = "Danny Bautista";
   };
+  qasaur = {
+    email = "marcus.engvall@engvall.company";
+    github = "qasaur";
+    githubId = 1158421;
+    name = "Marcus Engvall";
+    keys = [{
+      longkeyid = "rsa4096/0x745ECB0AF17BF30C";
+      fingerprint = "9116F648B20388E300CC110C745ECB0AF17BF30C";
+    }];
+  };
   q3k = {
     email = "q3k@q3k.org";
     github = "q3k";
diff --git a/pkgs/applications/blockchains/nanod/CMakeLists.txt.patch b/pkgs/applications/blockchains/nanod/CMakeLists.txt.patch
new file mode 100644
index 000000000000..5bbec1d39bea
--- /dev/null
+++ b/pkgs/applications/blockchains/nanod/CMakeLists.txt.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index b43f02f6..4470abbf 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -119,7 +119,7 @@ endif (RAIBLOCKS_SECURE_RPC)
+ 
+ include_directories (${CMAKE_SOURCE_DIR})
+ 
+-set(Boost_USE_STATIC_LIBS        ON)
++add_definitions(-DBOOST_LOG_DYN_LINK)
+ set(Boost_USE_MULTITHREADED      ON)
+ 
+ if (BOOST_CUSTOM)
diff --git a/pkgs/applications/blockchains/nanod/default.nix b/pkgs/applications/blockchains/nanod/default.nix
new file mode 100644
index 000000000000..5498a20c23c6
--- /dev/null
+++ b/pkgs/applications/blockchains/nanod/default.nix
@@ -0,0 +1,54 @@
+{ lib, stdenv, fetchFromGitHub, cmake, pkgconfig, boost, darwin, ocl-icd, opencl-headers, Foundation, OpenCL}:
+
+stdenv.mkDerivation rec {
+
+  pname = "nanod";
+  version = "20.0";
+
+  src = fetchFromGitHub {
+    owner = "nanocurrency";
+    repo = "nano-node";
+    rev = "V${version}";
+    sha256 = "12nrjjd89yjzx20d85ccmp395pl0djpx0x0qb8dgka8xfy11k7xn";
+    fetchSubmodules = true;
+  };
+
+  # Use a patch to force dynamic linking
+  patches = [
+    ./CMakeLists.txt.patch
+  ];
+
+  cmakeFlags = let
+    options = {
+      BOOST_ROOT = boost;
+      Boost_USE_STATIC_LIBS = "OFF";
+    };
+    optionToFlag = name: value: "-D${name}=${value}";
+  in lib.mapAttrsToList optionToFlag options;
+
+  nativeBuildInputs = [ cmake pkgconfig ];
+  buildInputs = [ boost ]
+                ++ stdenv.lib.optionals (!stdenv.isDarwin) [ ocl-icd opencl-headers ]
+                ++ stdenv.lib.optionals stdenv.isDarwin [ Foundation OpenCL ];
+
+  buildPhase = ''
+    make nano_node
+  '';
+
+  # Move executables under bin directory
+  postInstall = ''
+    mkdir -p $out/bin
+    mv nano_node $out/bin/nanod
+  '';
+
+  meta = {
+    inherit version;
+    description = "Nano is a digital payment protocol designed to be accessible and lightweight";
+    longDescription = "This package includes the Nano node software (nanod) that enables a machine to participate as a node on the live Nano network.";
+    homepage = https://nano.org;
+    license = lib.licenses.bsd2;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ qasaur ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d68bdccef67f..936e1b51edec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22693,6 +22693,10 @@ in
 
   nano-wallet = libsForQt5.callPackage ../applications/blockchains/nano-wallet { };
 
+  nanod = callPackage ../applications/blockchains/nanod {
+    inherit (darwin.apple_sdk.frameworks) Foundation OpenCL;
+  };
+
   namecoin  = callPackage ../applications/blockchains/namecoin.nix  { withGui = true; };
   namecoind = callPackage ../applications/blockchains/namecoin.nix { withGui = false; };
 
