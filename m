From: "Jakob Gillich" <jakob@gillich.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goPackages.inflect: add rev to package name
Date: Mon, 28 Dec 2015 16:35:48 +0000
Message-ID: <12002.patch.9a303f59d90a@nixpkgs.nixlore.dev>
In-Reply-To: <12002@nixpkgs.nixlore.dev>
References: <12002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12002/commits/9a303f59d90af1495babf9f036f26a05f00d62b1
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index e1825ace20d1..f361cf62a4ef 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -1744,14 +1744,14 @@ let
     goPackageAliases = [ "github.com/go-inf/inf" ];
   };
 
-  inflect = buildGoPackage {
-    name = "inflect";
+  inflect = buildGoPackage rec {
+    rev = "8961c3750a47b8c0b3e118d52513b97adf85a7e8";
+    name = "inflect-${stdenv.lib.strings.substring 0 7 rev}";
     goPackagePath = "bitbucket.org/pkg/inflect";
-    src = fetchFromBitbucket {
-      rev    = "8961c3750a47b8c0b3e118d52513b97adf85a7e8";
-      owner  = "pkg";
-      repo   = "inflect";
-      sha256 = "04iln5b9iyvr6bcn5cj2zq6vqk3a2b4vsy48y2kylhk7qnakip99";
+    src = fetchhg {
+      inherit rev;
+      url  = "https://bitbucket.org/pkg/inflect";
+      sha256 = "11qdyr5gdszy24ai1bh7sf0cgrb4q7g7fsd11kbpgj5hjiigxb9a";
     };
   };
 
