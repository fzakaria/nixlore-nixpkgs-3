From: "Isaac Shapira" <fresheyeball@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] kubernetes 1.5.2 -> 1.7.0
Date: Fri, 25 Aug 2017 21:51:09 +0000
Message-ID: <28575.patch.0ad843efdaeb@nixpkgs.nixlore.dev>
In-Reply-To: <28575@nixpkgs.nixlore.dev>
References: <28575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28575/commits/0ad843efdaeb3a69410ac0fbf76396dadcd01d73
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kubernetes/default.nix            | 9 +++++++--
 pkgs/top-level/all-packages.nix                          | 2 +-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index 8a2473e3500b..170abeda28fd 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -17,13 +17,13 @@ with lib;
 
 stdenv.mkDerivation rec {
   name = "kubernetes-${version}";
-  version = "1.6.9";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "kubernetes";
     repo = "kubernetes";
     rev = "v${version}";
-    sha256 = "08qv2ljycxkhxam8lz8wv9gq5sxcwvg2pnxiqdy4f49ki1cdj0iq";
+    sha256 = "0jsn2l5y006dpfwsiz7npdqr10lrpj5zgr1bxlj86c59l58mvy9a";
   };
 
   buildInputs = [ removeReferencesTo makeWrapper which go rsync go-bindata ];
@@ -40,6 +40,11 @@ stdenv.mkDerivation rec {
     patchShebangs ./hack
   '';
 
+  preBuild = ''
+    echo "verion:"
+    go version
+  '';
+
   WHAT="--use_go_build ${concatStringsSep " " components}";
 
   postBuild = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 896dc4e8e5e2..6aed2c8125ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14902,7 +14902,7 @@ with pkgs;
   ktorrent = libsForQt5.callPackage ../applications/networking/p2p/ktorrent { };
 
   kubernetes = callPackage ../applications/networking/cluster/kubernetes {
-    go = go_1_7;
+    go = go_1_8;
   };
 
   lame = callPackage ../development/libraries/lame { };
