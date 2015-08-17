From: "Kamil Chmielewski" <kamil.chm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glide: init at 0.4.1, and dependencies: cli-go: init at 1.2.0 cookoo: init at 1.2.0 go-gypsy: init at current master
Date: Mon, 17 Aug 2015 15:22:09 +0000
Message-ID: <9295.patch.992247745ee5@nixpkgs.nixlore.dev>
In-Reply-To: <9295@nixpkgs.nixlore.dev>
References: <9295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9295/commits/992247745ee540a00b585924be99b1e34bf53c48
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 080fc1d67474..826aa90e8d16 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -342,6 +342,13 @@ let
     propagatedBuildInputs = [ pflag ];
   };
 
+  cli-go = buildFromGitHub {
+    rev    = "v1.2.0";
+    owner  = "codegangsta";
+    repo   = "cli";
+    sha256 = "1axcpc8wgs0b66dpl36pz97pqbxkgvvbwz1b6rf7gl103jqpii40";
+  };
+
   columnize = buildFromGitHub {
     rev    = "44cb4788b2ec3c3d158dd3d1b50aba7d66f4b59a";
     owner  = "ryanuber";
@@ -522,6 +529,13 @@ let
     };
   };
 
+  cookoo = buildFromGitHub {
+    rev    = "v1.2.0";
+    owner  = "Masterminds";
+    repo   = "cookoo";
+    sha256 = "1mxqnxddny43k1shsvd39sfzfs0d20gv3vm9lcjp04g3b0rplck1";
+  };
+
   dbus = buildGoPackage rec {
     rev = "a5942dec6340eb0d57f43f2003c190ce06e43dea";
     name = "dbus-${stdenv.lib.strings.substring 0 7 rev}";
@@ -652,6 +666,14 @@ let
     subPackages = [ "./" ];  # don't try to build test fixtures
   };
 
+  glide = buildFromGitHub {
+    rev    = "0.4.1";
+    owner  = "Masterminds";
+    repo   = "glide";
+    sha256 = "0237l8s7z1ysfkv3kmw4788fg4kjcq2sh6073bjcwynz3hldkrlr";
+    buildInputs = [ cookoo cli-go go-gypsy ];
+  };
+
   gls = buildFromGitHub {
     rev    = "9a4a02dbe491bef4bab3c24fd9f3087d6c4c6690";
     owner  = "jtolds";
@@ -1038,6 +1060,13 @@ let
     buildInputs = [ go-querystring oauth2 ];
   };
 
+  go-gypsy = buildFromGitHub {
+    rev    = "42fc2c7ee9b8bd0ff636cd2d7a8c0a49491044c5";
+    owner  = "kylelemons";
+    repo   = "go-gypsy";
+    sha256 = "04iy8rdk19n7i18bqipknrcb8lsy1vr4d1iqyxsxq6rmb7298iwj";
+  };
+
   go-homedir = buildFromGitHub {
     rev    = "7d2d8c8a4e078ce3c58736ab521a40b37a504c52";
     owner  = "mitchellh";
