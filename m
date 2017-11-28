From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocaml-modules.cstruct: fix homepage eval
Date: Tue, 28 Nov 2017 01:15:31 +0000
Message-ID: <32128.patch.8ec08aa74f0e@nixpkgs.nixlore.dev>
In-Reply-To: <32128@nixpkgs.nixlore.dev>
References: <32128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32128/commits/8ec08aa74f0e79f3794f1065b0ce0bcea5d71a2e
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cstruct/default.nix         | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/ocaml-modules/cstruct/default.nix b/pkgs/development/ocaml-modules/cstruct/default.nix
index ad24415f1609..96410d600e79 100644
--- a/pkgs/development/ocaml-modules/cstruct/default.nix
+++ b/pkgs/development/ocaml-modules/cstruct/default.nix
@@ -1,28 +1,28 @@
 { stdenv, fetchurl, ocaml, jbuilder, findlib, sexplib, ocplib-endian }:
 
 stdenv.mkDerivation rec {
-	name = "ocaml${ocaml.version}-cstruct-${version}";
-	version = "3.0.2";
-	src = fetchurl {
-		url = "https://github.com/mirage/ocaml-cstruct/releases/download/v${version}/cstruct-${version}.tbz";
-		sha256 = "03caxcyzfjmbnnwa15zy9s1ckkl4sc834d1qkgi4jcs3zqchvd8z";
-	};
+  name = "ocaml${ocaml.version}-cstruct-${version}";
+  version = "3.0.2";
+  src = fetchurl {
+    url = "https://github.com/mirage/ocaml-cstruct/releases/download/v${version}/cstruct-${version}.tbz";
+    sha256 = "03caxcyzfjmbnnwa15zy9s1ckkl4sc834d1qkgi4jcs3zqchvd8z";
+  };
 
-	unpackCmd = "tar -xjf $curSrc";
+  unpackCmd = "tar -xjf $curSrc";
 
-	buildInputs = [ ocaml jbuilder findlib ];
+  buildInputs = [ ocaml jbuilder findlib ];
 
-	propagatedBuildInputs = [ sexplib ocplib-endian ];
+  propagatedBuildInputs = [ sexplib ocplib-endian ];
 
-	buildPhase = "jbuilder build -p cstruct";
+  buildPhase = "jbuilder build -p cstruct";
 
-	inherit (jbuilder) installPhase;
+  inherit (jbuilder) installPhase;
 
-	meta = {
-		description = "Access C-like structures directly from OCaml";
-		license = stdenv.lib.licenses.isc;
-		maintainers = [ stdenv.lib.maintainers.vbgl ];
-		inherit (src.meta) homepage;
-		inherit (ocaml.meta) platforms;
-	};
+  meta = {
+    description = "Access C-like structures directly from OCaml";
+    license = stdenv.lib.licenses.isc;
+    maintainers = [ stdenv.lib.maintainers.vbgl ];
+    homepage = "https://github.com/mirage/ocaml-cstruct";
+    inherit (ocaml.meta) platforms;
+  };
 }
