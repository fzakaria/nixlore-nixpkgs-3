From: "Cody Allen" <ceedubs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] metals: 0.3.1 -> 0.3.2
Date: Fri, 14 Dec 2018 05:02:06 +0000
Message-ID: <51988.patch.4dc6d3ff47c4@nixpkgs.nixlore.dev>
In-Reply-To: <51988@nixpkgs.nixlore.dev>
References: <51988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51988/commits/4dc6d3ff47c4349dec4dd86cf377dc2dc5e0735b
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also added coconnor as a maintainer per request.
---
 pkgs/development/tools/metals/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/metals/default.nix b/pkgs/development/tools/metals/default.nix
index 9a06e3efc2d3..d3f310db7818 100644
--- a/pkgs/development/tools/metals/default.nix
+++ b/pkgs/development/tools/metals/default.nix
@@ -2,7 +2,7 @@
 
 let
   baseName = "metals";
-  version = "0.3.1";
+  version = "0.3.2";
   deps = stdenv.mkDerivation {
     name = "${baseName}-deps-${version}";
     buildCommand = ''
@@ -14,7 +14,7 @@ let
     '';
     outputHashMode = "recursive";
     outputHashAlgo = "sha256";
-    outputHash     = "09p0y9fh6awl3vrdxwa3jd33y7q0kk97sv45lxyh5a2ri5d85wnc";
+    outputHash     = "12hvnvrm63z2ibwzkr3c9fbx32dfkcfvp1pmmc3s6jqfjl5wnlgm";
   };
 in
 stdenv.mkDerivation {
@@ -47,6 +47,6 @@ stdenv.mkDerivation {
         -Xmx4G
         -Dmetals.client=vim-lsc
     '';
-    maintainers = with maintainers; [ ceedubs ];
+    maintainers = with maintainers; [ ceedubs coconnor ];
   };
 }
