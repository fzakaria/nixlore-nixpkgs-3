From: "Isaac Shapira" <fresheyeball@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] no prebuild
Date: Fri, 25 Aug 2017 21:51:11 +0000
Message-ID: <28575.patch.1b1a1e7060ea@nixpkgs.nixlore.dev>
In-Reply-To: <28575@nixpkgs.nixlore.dev>
References: <28575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28575/commits/1b1a1e7060ea7cae306c7cdd3eb9b5491cffae3d
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubernetes/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index 6b3f21087c09..3606296a7629 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -40,11 +40,6 @@ stdenv.mkDerivation rec {
     patchShebangs ./hack
   '';
 
-  preBuild = ''
-    echo "verion:"
-    go version
-  '';
-
   WHAT="--use_go_build ${concatStringsSep " " components}";
 
   postBuild = ''
