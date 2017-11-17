From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libmsgpack-1_4: Drop package. Broken with gcc-7 and not depended on.
Date: Fri, 17 Nov 2017 06:28:26 +0000
Message-ID: <31764.patch.26f1ae6ee4a7@nixpkgs.nixlore.dev>
In-Reply-To: <31764@nixpkgs.nixlore.dev>
References: <31764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31764/commits/26f1ae6ee4a7bfb8d673eef2a4cf6e032471e29c
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmsgpack/1.4.nix | 12 ------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 13 deletions(-)
 delete mode 100644 pkgs/development/libraries/libmsgpack/1.4.nix

diff --git a/pkgs/development/libraries/libmsgpack/1.4.nix b/pkgs/development/libraries/libmsgpack/1.4.nix
deleted file mode 100644
index 2779162feb8a..000000000000
--- a/pkgs/development/libraries/libmsgpack/1.4.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ callPackage, fetchFromGitHub, ... } @ args:
-
-callPackage ./generic.nix (args // rec {
-  version = "1.4.2";
-
-  src = fetchFromGitHub {
-    owner = "msgpack";
-    repo = "msgpack-c";
-    rev = "cpp-${version}";
-    sha256 = "0zlanifi5hmm303pzykpidq5jbapl891zwkwhkllfn8ab1jvzbaa";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb04e27fac0b..5f8fa8b77b0c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9265,7 +9265,6 @@ with pkgs;
 
   libmsgpack = callPackage ../development/libraries/libmsgpack { };
   libmsgpack_2_0 = callPackage ../development/libraries/libmsgpack/2.0.nix { };
-  libmsgpack_1_4 = callPackage ../development/libraries/libmsgpack/1.4.nix { };
 
   libmysqlconnectorcpp = callPackage ../development/libraries/libmysqlconnectorcpp {
     mysql = mysql57;
