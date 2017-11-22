From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] docbook5: propagate findXMLCatalogs
Date: Wed, 22 Nov 2017 22:23:10 +0000
Message-ID: <31952.patch.53974fd28931@nixpkgs.nixlore.dev>
In-Reply-To: <31952@nixpkgs.nixlore.dev>
References: <31952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31952/commits/53974fd28931e856da561803102707a5a22e44ce
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix b/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix
index 4986101584e1..50b895dbc58b 100644
--- a/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix
+++ b/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, unzip }:
+{ lib, stdenv, fetchurl, unzip, findXMLCatalogs }:
 
 stdenv.mkDerivation {
   name = "docbook5-5.0";
@@ -10,6 +10,8 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ unzip ];
 
+  propagatedBuildInputs = [ findXMLCatalogs ];
+
   installPhase =
     ''
       dst=$out/share/xml/docbook-5.0
