From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etcd: update to 2.0.9
Date: Mon, 08 Jun 2015 11:20:38 +0000
Message-ID: <8224.patch.43ca7e53004e@nixpkgs.nixlore.dev>
In-Reply-To: <8224@nixpkgs.nixlore.dev>
References: <8224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8224/commits/43ca7e53004e7b14f3d3c31389b865b9916362b4
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etcd/default.nix  |  4 ++--
 pkgs/top-level/go-packages.nix | 19 ++++++++++++++++---
 2 files changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/etcd/default.nix b/pkgs/servers/etcd/default.nix
index 89ea70d46c53..3bd39b9fe52e 100644
--- a/pkgs/servers/etcd/default.nix
+++ b/pkgs/servers/etcd/default.nix
@@ -3,14 +3,14 @@
 with goPackages;
 
 buildGoPackage rec {
-  version = "2.0.0";
+  version = "2.0.9";
   name = "etcd-${version}";
   goPackagePath = "github.com/coreos/etcd";
   src = fetchFromGitHub {
     owner = "coreos";
     repo = "etcd";
     rev = "v${version}";
-    sha256 = "1s3jilzlqyh2i81pv79cgap6dfj7qrfrwcv4w9lic5ivznz413vc";
+    sha256 = "0da5jcm3z6r3cyh709hdn6i0mfkkwj82w3df0j34g5fxwf9kxx2q";
   };
 
   subPackages = [ "./" ];
diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 1181d8e2b607..85cbc0773e42 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -1020,6 +1020,19 @@ let
     };
   };
 
+  go-codec = buildGoPackage rec {
+    rev = "821cda7e48749cacf7cad2c6ed01e96457ca7e9d";
+    name = "go-codec-${stdenv.lib.strings.substring 0 7 rev}";
+    goPackagePath = "github.com/ugorji/go/codec";
+
+    src = fetchFromGitHub {
+      inherit rev;
+      owner = "ugorji";
+      repo = "go";
+      sha256 = "1ay1l6gijxjgc7j0093drp5mjm93fmrp7r20qbqz4k05l43mqb3j";
+    };
+  };
+
   go-colortext = buildGoPackage rec {
     rev = "13eaeb896f5985a1ab74ddea58707a73d875ba57";
     name = "go-colortext-${stdenv.lib.strings.substring 0 7 rev}";
@@ -1034,16 +1047,16 @@ let
   };
 
   go-etcd = buildGoPackage rec {
-    rev = "4734e7aca379f0d7fcdf04fbb2101696a4b45ce8";
+    rev = "4cceaf7283b76f27c4a732b20730dcdb61053bf5";
     name = "go-etcd-${stdenv.lib.strings.substring 0 7 rev}";
     goPackagePath = "github.com/coreos/go-etcd";
     src = fetchFromGitHub {
       inherit rev;
       owner = "coreos";
       repo = "go-etcd";
-      sha256 = "0zqr7mzd5kq0rnxj3zx5x5wwbmjkg365farwv72hzrsvq6g8zczr";
+      sha256 = "1pxrqkgnvlzq9wg9702lw8hhl8dj2gnh4dq1k90v1x9lidbw07b6";
     };
-    buildInputs = [ pkgs.etcd ];
+    buildInputs = [ pkgs.etcd go-codec ];
   };
 
   go-flags = buildGoPackage rec {
