From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rasterio: 0.23.0 -> 0.25.2
Date: Wed, 23 Dec 2026 00:12:56 +0000
Message-ID: <606217.patch.95a4c7529d95@nixpkgs.nixlore.dev>
In-Reply-To: <606217@nixpkgs.nixlore.dev>
References: <606217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606217/commits/95a4c7529d95ff1610005cabb5aa914266763f76
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rasterio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rasterio/default.nix b/pkgs/development/python-modules/rasterio/default.nix
index bf2a9d662894..afcc409b7a54 100644
--- a/pkgs/development/python-modules/rasterio/default.nix
+++ b/pkgs/development/python-modules/rasterio/default.nix
@@ -38,19 +38,19 @@
 
 buildPythonPackage rec {
   pname = "rasterio";
-  version = "1.5.1";
+  version = "1.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rasterio";
     repo = "rasterio";
     tag = version;
-    hash = "sha256-sg7c18+Gd6KObPQS7h9Jwj5iXUx5Cz1lcKSRERDMdL0=";
+    hash = "sha256-FqHGsHnGgckYHmCg9ZTpvxEEC2hq8LmYeLAG0c3ZuvE=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "cython>=3.1,<=3.2" cython
+      --replace-fail "cython>=3.1,<=3.3" cython
   '';
 
   build-system = [
