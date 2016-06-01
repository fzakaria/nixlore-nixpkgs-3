From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <theophane.hufschmitt@polytechnique.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ppx_tools : discriminate on compiler version
Date: Wed, 01 Jun 2016 17:42:56 +0000
Message-ID: <15904.patch.727f878ae216@nixpkgs.nixlore.dev>
In-Reply-To: <15904@nixpkgs.nixlore.dev>
References: <15904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15904/commits/727f878ae2166a595d41420de718c3c40fca3b32
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ppx_tools/default.nix       | 37 +++++++++++++++----
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ppx_tools/default.nix b/pkgs/development/ocaml-modules/ppx_tools/default.nix
index 377dc32751a7..8219d1f070b5 100644
--- a/pkgs/development/ocaml-modules/ppx_tools/default.nix
+++ b/pkgs/development/ocaml-modules/ppx_tools/default.nix
@@ -1,15 +1,36 @@
-{ stdenv, fetchzip, ocaml, findlib }:
+{ stdenv, fetchFromGitHub, ocaml, buildOcaml, lib }:
 
-stdenv.mkDerivation {
-  name = "ocaml-ppx_tools-5.0+4.02";
-  src = fetchzip {
-    url = https://github.com/alainfrisch/ppx_tools/archive/5.0+4.02.0.tar.gz;
-    sha256 = "16drjk0qafjls8blng69qiv35a84wlafpk16grrg2i3x19p8dlj8";
+let
+  # The library has different releases for each version of Ocaml
+  checksums = {
+    "4.02.0" = "16drjk0qafjls8blng69qiv35a84wlafpk16grrg2i3x19p8dlj8";
+    "4.03.0" = "061v1fl5z7z3ywi4ppryrlcywnvnqbsw83ppq72qmkc7ma4603jg";
   };
+  ocamlVersion = lib.getVersion ocaml;
 
-  buildInputs = [ ocaml findlib ];
+  # get the version corresponding to the current compiler
+  variant = lib.fold (accu: cur:
+    if lib.versionAtLeast ocamlVersion cur
+        && lib.versionAtLeast cur accu
+    then
+      cur
+    else accu
+    )
+    "0"
+    (lib.mapAttrsToList (name: _: name) checksums);
+in
 
-  createFindlibDestdir = true;
+assert (variant != "0");
+
+buildOcaml rec {
+  version = "5.0";
+  name = "ppx_tools";
+  src = fetchFromGitHub {
+    owner = "alainfrisch";
+    repo = name;
+    rev = version + "+" + variant;
+    sha256 = checksums."${variant}";
+  };
 
   meta = with stdenv.lib; {
     description = "Tools for authors of ppx rewriters";
