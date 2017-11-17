From: "adisbladis" <adis@blad.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libmsgpack-2_0: Drop package. Broken with gcc-7 and not depended on.
Date: Fri, 17 Nov 2017 06:28:27 +0000
Message-ID: <31764.patch.253d9b6c5765@nixpkgs.nixlore.dev>
In-Reply-To: <31764@nixpkgs.nixlore.dev>
References: <31764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31764/commits/253d9b6c576548707d985f369d0664323bb5ea07
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libmsgpack/2.0.nix | 12 ------------
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 13 deletions(-)
 delete mode 100644 pkgs/development/libraries/libmsgpack/2.0.nix

diff --git a/pkgs/development/libraries/libmsgpack/2.0.nix b/pkgs/development/libraries/libmsgpack/2.0.nix
deleted file mode 100644
index d8282b126872..000000000000
--- a/pkgs/development/libraries/libmsgpack/2.0.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{ callPackage, fetchFromGitHub, ... } @ args:
-
-callPackage ./generic.nix (args // rec {
-  version = "2.0.0";
-
-  src = fetchFromGitHub {
-    owner  = "msgpack";
-    repo   = "msgpack-c";
-    rev    = "cpp-${version}";
-    sha256 = "189m44pwpcpf7g4yhzfla4djqyp2kl54wxmwfaj94gwgj5s370i7";
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f8fa8b77b0c..a5dbfde6fd38 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9264,7 +9264,6 @@ with pkgs;
   libmtp = callPackage ../development/libraries/libmtp { };
 
   libmsgpack = callPackage ../development/libraries/libmsgpack { };
-  libmsgpack_2_0 = callPackage ../development/libraries/libmsgpack/2.0.nix { };
 
   libmysqlconnectorcpp = callPackage ../development/libraries/libmysqlconnectorcpp {
     mysql = mysql57;
