From: "Danylo Hlynskyi" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tegola: remove extra newlines, use fetchFromGitHub
Date: Wed, 16 Jan 2019 19:14:25 +0000
Message-ID: <54087.patch.74c1f42418ed@nixpkgs.nixlore.dev>
In-Reply-To: <54087@nixpkgs.nixlore.dev>
References: <54087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54087/commits/74c1f42418edb7a1c4936fff88ef19248d782a3e
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tegola/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/servers/tegola/default.nix b/pkgs/servers/tegola/default.nix
index 704e2b7f053a..967eea25d3fb 100644
--- a/pkgs/servers/tegola/default.nix
+++ b/pkgs/servers/tegola/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoPackage, fetchgit }:
+{ stdenv, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
   name = "tegola-${version}";
@@ -7,9 +7,10 @@ buildGoPackage rec {
 
   goPackagePath = "github.com/go-spatial/tegola";
 
-  src = fetchgit {
+  src = fetchFromGitHub {
+    owner = "go-spatial";
+    repo = "tegola";
     inherit rev;
-    url = "https://github.com/go-spatial/tegola";
     sha256 = "1f70vsrj3i1d0kg76a8s741nps71hrglgyyrz2xm6a8b31w833pi";
   };
 
@@ -20,7 +21,4 @@ buildGoPackage rec {
     platforms = platforms.unix;
     license = licenses.mit;
   };
-
 }
-
-
