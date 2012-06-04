From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update Django to version 1.4.
Date: Mon, 04 Jun 2012 17:59:22 +0000
Message-ID: <2.patch.d687cc88ca14@nixpkgs.nixlore.dev>
In-Reply-To: <2@nixpkgs.nixlore.dev>
References: <2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2/commits/d687cc88ca14297ee9d6ab0491b33a5751eb4f2b
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cfd15c7105f4..22f63958c109 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -461,11 +461,12 @@ let pythonPackages = python.modules // rec {
 
   
   django = buildPythonPackage rec {
-    name = "Django-1.3.1";
+    name = "Django-${version}";
+    version = "1.4";
 
     src = fetchurl {
-      url = "http://www.djangoproject.com/m/releases/1.3/${name}.tar.gz";
-      sha256 = "0sqmvqy3y5h76pa3zjcnyiy5x01bzzy03afdp2qdwqx0x321i4dg";
+      url = "http://www.djangoproject.com/m/releases/${version}/${name}.tar.gz";
+      sha256 = "1sc8ajixaqfylb7jmmhn38hgbnqipylh1sqmpicx7rqhxbxvm5n0";
     };
 
     doCheck = false;
