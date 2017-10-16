From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/30] docbook5: propagate findXMLCatalogs
Date: Mon, 16 Oct 2017 00:44:06 +0000
Message-ID: <30457.patch.e8da4890e387@nixpkgs.nixlore.dev>
In-Reply-To: <30457@nixpkgs.nixlore.dev>
References: <30457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30457/commits/e8da4890e387ac2b395db2291a87fc3996571e51
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix b/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix
index a9d09945d7ff..f928add41abb 100644
--- a/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix
+++ b/pkgs/data/sgml+xml/schemas/docbook-5.0/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, unzip }:
+{ lib, stdenv, fetchurl, unzip, findXMLCatalogs }:
 
 stdenv.mkDerivation {
   name = "docbook5-5.0";
@@ -10,6 +10,8 @@ stdenv.mkDerivation {
 
   buildInputs = [ unzip ];
 
+  propagatedBuildInputs = [ findXMLCatalogs ];
+
   installPhase =
     ''
       dst=$out/share/xml/docbook-5.0
