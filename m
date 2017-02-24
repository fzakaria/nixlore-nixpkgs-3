From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] ocamlPackages.sexplib: init at 113.33.00+4.03
Date: Fri, 24 Feb 2017 23:13:57 +0000
Message-ID: <23158.patch.be427d6e51ec@nixpkgs.nixlore.dev>
In-Reply-To: <23158@nixpkgs.nixlore.dev>
References: <23158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23158/commits/be427d6e51ecddd63424e02f6ddf68fa1d67fd3b
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../janestreet/sexplib-113_33_00.nix           | 18 ++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix              |  4 +++-
 2 files changed, 21 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/ocaml-modules/janestreet/sexplib-113_33_00.nix

diff --git a/pkgs/development/ocaml-modules/janestreet/sexplib-113_33_00.nix b/pkgs/development/ocaml-modules/janestreet/sexplib-113_33_00.nix
new file mode 100644
index 000000000000..93808a565626
--- /dev/null
+++ b/pkgs/development/ocaml-modules/janestreet/sexplib-113_33_00.nix
@@ -0,0 +1,18 @@
+{ stdenv, fetchurl, ocaml, findlib, ocamlbuild, opam, topkg }:
+
+stdenv.mkDerivation {
+  name = "ocaml${ocaml.version}-sexplib-133.33.00+4.03";
+  src = fetchurl {
+    url = http://ocaml.janestreet.com/ocaml-core/113.33/files/sexplib-113.33.00+4.03.tar.gz;
+    sha256 = "1dirdrags3z8m80z1vczfnpdfzgcvm2wyy7g61fxdr8h3jgixpl3";
+  };
+
+  buildInputs = [ ocaml findlib ocamlbuild opam ];
+
+  inherit (topkg) installPhase;
+
+  meta = {
+    license = stdenv.lib.licenses.asl20;
+    inherit (ocaml.meta) platforms;
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 339f6eb84e38..ebc09ecc84f7 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -613,7 +613,9 @@ let
       else fieldslib_p4;
 
     sexplib =
-      if lib.versionOlder "4.02" ocaml.version
+      if lib.versionOlder "4.03" ocaml.version
+      then callPackage ../development/ocaml-modules/janestreet/sexplib-113_33_00.nix {}
+      else if lib.versionOlder "4.02" ocaml.version
       then callPackage ../development/ocaml-modules/janestreet/sexplib.nix {}
       else sexplib_p4;
 
