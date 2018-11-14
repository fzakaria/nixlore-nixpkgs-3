From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.camlp5: 7.06 -> 7.07
Date: Wed, 14 Nov 2018 07:32:15 +0000
Message-ID: <50343.patch.5441669f3f4f@nixpkgs.nixlore.dev>
In-Reply-To: <50343@nixpkgs.nixlore.dev>
References: <50343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50343/commits/5441669f3f4f16fedf24796f4dbf89e473ee4586
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping the legacy (7.06) version around, needed by hol_light
---
 .../tools/ocaml/camlp5/default.nix            | 24 ++++++++++++-------
 pkgs/top-level/ocaml-packages.nix             |  4 +++-
 2 files changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/ocaml/camlp5/default.nix b/pkgs/development/tools/ocaml/camlp5/default.nix
index da88a09d7719..ca053138d800 100644
--- a/pkgs/development/tools/ocaml/camlp5/default.nix
+++ b/pkgs/development/tools/ocaml/camlp5/default.nix
@@ -1,21 +1,29 @@
-{ stdenv, fetchzip, ocaml, transitional ? false }:
+{ stdenv, fetchzip, ocaml, legacy ? false }:
 
-let
+let params =
+  if legacy then {
+    minor-version = "06";
+    sha256 = "02zg6qjkzx58zmp79364s5jyqhh56nclcz1jzhh53hk37g9f96qf";
+  } else {
+    minor-version = "07";
+    sha256 = "1c8v45553ccbqha2ypfranqlgw06rr5wjr2hlnrx5bf9jfq0h0dn";
+  };
   metafile = ./META;
+  opt = stdenv.lib.optionalString legacy;
 in
 
 stdenv.mkDerivation {
 
-  name = "camlp5${if transitional then "_transitional" else ""}-7.06";
+  name = "camlp5-7.${params.minor-version}";
 
   src = fetchzip {
-    url = https://github.com/camlp5/camlp5/archive/rel706.tar.gz;
-    sha256 = "02zg6qjkzx58zmp79364s5jyqhh56nclcz1jzhh53hk37g9f96qf";
+    url = "https://github.com/camlp5/camlp5/archive/rel7${params.minor-version}.tar.gz";
+    inherit (params) sha256;
   };
 
   buildInputs = [ ocaml ];
 
-  postPatch = ''
+  postPatch = opt ''
     for p in compile/compile.sh config/Makefile.tpl test/Makefile test/check_ocaml_versions.sh
     do
       substituteInPlace $p --replace '/bin/rm' rm
@@ -24,12 +32,12 @@ stdenv.mkDerivation {
 
   prefixKey = "-prefix ";
 
-  preConfigure = "configureFlagsArray=(" +  (if transitional then "--transitional" else "--strict") +
+  preConfigure = "configureFlagsArray=(--strict" +
                   " --libdir $out/lib/ocaml/${ocaml.version}/site-lib)";
 
   buildFlags = "world.opt";
 
-  postInstall = "cp ${metafile} $out/lib/ocaml/${ocaml.version}/site-lib/camlp5/META";
+  postInstall = opt "cp ${metafile} $out/lib/ocaml/${ocaml.version}/site-lib/camlp5/META";
 
   dontStrip = true;
 
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 1d0c14914362..cf06b52c5ba0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1039,7 +1039,9 @@ let
       enableX11 = config.unison.enableX11 or true;
     };
 
-    hol_light = callPackage ../applications/science/logic/hol_light { };
+    hol_light = callPackage ../applications/science/logic/hol_light {
+      camlp5 = callPackage ../development/tools/ocaml/camlp5 { legacy = true; };
+    };
 
   };
     in (ocamlPackages.janeStreet // ocamlPackages);
