From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] ocamlPackgaes: inital package of atd-1.1.2 and atdgen-1.4.1
Date: Mon, 03 Nov 2014 14:44:01 +0000
Message-ID: <4806.patch.54be74c0d458@nixpkgs.nixlore.dev>
In-Reply-To: <4806@nixpkgs.nixlore.dev>
References: <4806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4806/commits/54be74c0d4585f33720711aecc8e51f1aa12a846
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/atd/default.nix | 22 ++++++++++++++++++
 .../tools/ocaml/atdgen/default.nix            | 23 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 ++++
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/atd/default.nix
 create mode 100644 pkgs/development/tools/ocaml/atdgen/default.nix

diff --git a/pkgs/development/ocaml-modules/atd/default.nix b/pkgs/development/ocaml-modules/atd/default.nix
new file mode 100644
index 000000000000..5dcd5b318c9f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/atd/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, which, ocaml, findlib, menhir, easy-format }:
+
+stdenv.mkDerivation rec {
+  name = "atd-1.1.2";
+  
+  src = fetchurl {
+    url = "http://mjambon.com/releases/atd/${name}.tar.gz";
+    sha256 = "14bjlflx8fm5xm4rj393xyqyy9yaz72qjki7lklpbv9a35ihrw8f";
+  };
+
+  buildInputs = [ which ocaml findlib menhir easy-format ];
+
+  createFindlibDestdir = true;
+
+  preBuild = "makeFlagsArray=(PREFIX=$out)";
+  preInstall = "mkdir -p $out/bin";
+
+  meta = with stdenv.lib;
+    { description = "Parser for the ATD data format description language";
+      maintainers = with maintainers; [ emery ];
+    };
+}
diff --git a/pkgs/development/tools/ocaml/atdgen/default.nix b/pkgs/development/tools/ocaml/atdgen/default.nix
new file mode 100644
index 000000000000..7cb9b6489943
--- /dev/null
+++ b/pkgs/development/tools/ocaml/atdgen/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchurl, which, ocaml, findlib, atd, biniou, yojson }:
+
+let version = "1.4.1"; in
+stdenv.mkDerivation {
+  name = "atdgen-${version}";
+
+  src = fetchurl {
+    url = "http://mjambon.com/releases/atdgen/atdgen-${version}.tar.gz";
+    sha256 = "0r580xnniz8zm1lv505nfkj7knpplnmskw72i2m40xsnaf4q2f1g";
+  };
+
+  buildInputs = [ which ocaml findlib atd biniou yojson ];
+
+  createFindlibDestdir = true;
+
+  preBuild = "export PREFIX=$out";
+  preInstall = "mkdir -p $out/bin";
+
+  meta = with stdenv.lib;
+    { description = "Program that takes as input type definitions in the ATD syntax and produces OCaml code suitable for data serialization and deserialization";
+      maintainers = with maintainers; [ emery ];
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6998ed076298..b55ca2d35af9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3508,6 +3508,10 @@ let
 
     ansiterminal = callPackage ../development/ocaml-modules/ansiterminal { };
 
+    atd = callPackage ../development/ocaml-modules/atd { };
+
+    atdgen = callPackage ../development/tools/ocaml/atdgen { };
+
     bolt = callPackage ../development/ocaml-modules/bolt { };
 
     camlidl = callPackage ../development/tools/ocaml/camlidl { };
