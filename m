From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] Adds ocaml-config-file
Date: Sat, 17 Jan 2015 11:01:19 +0000
Message-ID: <5812.patch.81b57bb8ef75@nixpkgs.nixlore.dev>
In-Reply-To: <5812@nixpkgs.nixlore.dev>
References: <5812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5812/commits/81b57bb8ef757b3acf8316236eae9c9584d458c5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config-file is an OCaml library used to manage the configuration
file(s) of an application.

Homepage: http://config-file.forge.ocamlcore.org/
---
 .../ocaml-modules/config-file/default.nix     | 22 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/config-file/default.nix

diff --git a/pkgs/development/ocaml-modules/config-file/default.nix b/pkgs/development/ocaml-modules/config-file/default.nix
new file mode 100644
index 000000000000..15eb06667778
--- /dev/null
+++ b/pkgs/development/ocaml-modules/config-file/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, ocaml, findlib, camlp4 }:
+
+stdenv.mkDerivation {
+  name = "ocaml-config-file-1.2";
+
+  src = fetchurl {
+    url = https://forge.ocamlcore.org/frs/download.php/1387/config-file-1.2.tar.gz;
+    sha256 = "1b02yxcnsjhr05ssh2br2ka4hxsjpdw34ldl3nk33wfnkwk7g67q";
+  };
+
+  buildInputs = [ ocaml findlib camlp4 ];
+
+  createFindlibDestdir = true;
+
+  meta = {
+    homepage = http://config-file.forge.ocamlcore.org/;
+    platforms = ocaml.meta.platforms;
+    description = "An OCaml library used to manage the configuration file(s) of an application";
+    license = stdenv.lib.licenses.lgpl2Plus;
+    maintainers = with stdenv.lib.maintainers; [ vbgl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dd9dc457a01f..775efdc5d949 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3711,6 +3711,8 @@ let
 
     cmdliner = callPackage ../development/ocaml-modules/cmdliner { };
 
+    config-file = callPackage ../development/ocaml-modules/config-file { };
+
     cppo = callPackage ../development/tools/ocaml/cppo { };
 
     cryptokit = callPackage ../development/ocaml-modules/cryptokit { };
