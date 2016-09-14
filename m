From: "Matthew Maurer" <matthew.r.maurer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/45] Legacy library + old compiler = normal name (OCaml)
Date: Wed, 14 Sep 2016 02:19:52 +0000
Message-ID: <18572.patch.f10067be1fc5@nixpkgs.nixlore.dev>
In-Reply-To: <18572@nixpkgs.nixlore.dev>
References: <18572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18572/commits/f10067be1fc5e6afa9d04a61c0f92ccb2661c69b
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For legacy camlp4 libraries, if we are using a pre-4.02 compiler, and
so don't have ppx access, allow access to the legacy library under the
normal name.
---
 pkgs/top-level/all-packages.nix | 50 ++++++++++++++++++++++++++-------
 1 file changed, 40 insertions(+), 10 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 900a9899948a..fcd28fb8a430 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5560,25 +5560,55 @@ in
 
 
     # Core sublibs
-    typerep = callPackage ../development/ocaml-modules/janestreet/typerep.nix {};
+    typerep =
+      if lib.versionOlder "4.02" ocaml_version
+      then callPackage ../development/ocaml-modules/janestreet/typerep.nix {}
+      else typerep_p4;
 
-    fieldslib = callPackage ../development/ocaml-modules/janestreet/fieldslib.nix {};
+    fieldslib =
+      if lib.versionOlder "4.02" ocaml_version
+      then callPackage ../development/ocaml-modules/janestreet/fieldslib.nix {}
+      else fieldslib_p4;
 
-    sexplib = callPackage ../development/ocaml-modules/janestreet/sexplib.nix {};
+    sexplib =
+      if lib.versionOlder "4.02" ocaml_version
+      then callPackage ../development/ocaml-modules/janestreet/sexplib.nix {}
+      else sexplib_p4;
 
-    variantslib = callPackage ../development/ocaml-modules/janestreet/variantslib.nix {};
+    variantslib =
+      if lib.versionOlder "4.02" ocaml_version
+      then callPackage ../development/ocaml-modules/janestreet/variantslib.nix {}
+      else variantslib_p4;
 
-    bin_prot = callPackage ../development/ocaml-modules/janestreet/bin_prot.nix {};
+    bin_prot =
+      if lib.versionOlder "4.02" ocaml_version
+      then callPackage ../development/ocaml-modules/janestreet/bin_prot.nix {}
+      else bin_prot_p4;
 
-    core_kernel = callPackage ../development/ocaml-modules/janestreet/core_kernel.nix {};
+    core_kernel =
+      if lib.versionOlder "4.02" ocaml_version
+      then callPackage ../development/ocaml-modules/janestreet/core_kernel.nix {}
+      else core_kernel_p4;
 
-    core = callPackage ../development/ocaml-modules/janestreet/core.nix {};
+    core =
+      if lib.versionOlder "4.02" ocaml_version
+      then callPackage ../development/ocaml-modules/janestreet/core.nix {}
+      else core_p4;
 
-    re2 = callPackage ../development/ocaml-modules/janestreet/re2.nix {};
+    re2 =
+      if lib.versionOlder "4.02" ocaml_version
+      then callPackage ../development/ocaml-modules/janestreet/re2.nix {}
+      else re2_p4;
 
-    textutils = callPackage ../development/ocaml-modules/janestreet/textutils.nix {};
+    textutils =
+      if lib.versionOlder "4.02" ocaml_version
+      then callPackage ../development/ocaml-modules/janestreet/textutils.nix {}
+      else textutils_p4;
 
-    core_extended = callPackage ../development/ocaml-modules/janestreet/core-extended.nix {};
+    core_extended =
+      if lib.versionOlder "4.02" ocaml_version
+      then callPackage ../development/ocaml-modules/janestreet/core-extended.nix {}
+      else core_extended_p4;
   };
 
   ocamlPackages = recurseIntoAttrs ocamlPackages_4_01_0;
