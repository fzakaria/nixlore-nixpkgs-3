From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.gendarme: new encoders cbr, msgpack, otoml
Date: Fri, 11 Dec 2026 19:48:28 +0000
Message-ID: <600981.patch.8e8e0f210683@nixpkgs.nixlore.dev>
In-Reply-To: <600981@nixpkgs.nixlore.dev>
References: <600981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600981/commits/8e8e0f2106830c84c360d9f95623e940a3f2ea87
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

toml -> otoml
to-ml -> toml

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../gendarme/encoders/cbor/default.nix            | 15 +++++++++++++++
 .../ocaml-modules/gendarme/encoders/default.nix   |  4 ++++
 .../gendarme/encoders/msgpack/default.nix         | 15 +++++++++++++++
 .../gendarme/encoders/otoml/default.nix           | 15 +++++++++++++++
 .../gendarme/encoders/to-ml/default.nix           | 15 +++++++++++++++
 .../gendarme/encoders/toml/default.nix            |  6 +++---
 pkgs/top-level/ocaml-packages.nix                 |  8 ++++++++
 7 files changed, 75 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/gendarme/encoders/cbor/default.nix
 create mode 100644 pkgs/development/ocaml-modules/gendarme/encoders/msgpack/default.nix
 create mode 100644 pkgs/development/ocaml-modules/gendarme/encoders/otoml/default.nix
 create mode 100644 pkgs/development/ocaml-modules/gendarme/encoders/to-ml/default.nix

diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/cbor/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/cbor/default.nix
new file mode 100644
index 000000000000..41f42597984e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/cbor/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkGendarmeEncoder,
+  cbor,
+  ppx_marshal_ext,
+}:
+
+mkGendarmeEncoder {
+  propagatedBuildInputs = [
+    cbor
+    ppx_marshal_ext
+  ];
+
+  meta.description = "Marshal OCaml data structures to CBOR";
+}
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/default.nix
index f2179c46f050..34db3565288b 100644
--- a/pkgs/development/ocaml-modules/gendarme/encoders/default.nix
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/default.nix
@@ -10,10 +10,14 @@
 }:
 
 assert lib.elem type [
+  "cbor"
   "csv"
   "ezjsonm"
   "json"
+  "msgpack"
+  "otoml"
   "toml"
+  "to-ml"
   "yaml"
   "yojson"
 ];
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/msgpack/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/msgpack/default.nix
new file mode 100644
index 000000000000..1ee06a2bc8e3
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/msgpack/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkGendarmeEncoder,
+  ppx_marshal_ext,
+  msgpck,
+}:
+
+mkGendarmeEncoder {
+  propagatedBuildInputs = [
+    ppx_marshal_ext
+    msgpck
+  ];
+
+  meta.description = "Marshal OCaml data structures to MessagePack";
+}
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/otoml/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/otoml/default.nix
new file mode 100644
index 000000000000..d7fa29d5b73b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/otoml/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkGendarmeEncoder,
+  ppx_marshal_ext,
+  otoml,
+}:
+
+mkGendarmeEncoder {
+  propagatedBuildInputs = [
+    ppx_marshal_ext
+    otoml
+  ];
+
+  meta.description = "Marshal OCaml data structures to TOML using OTOML";
+}
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/to-ml/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/to-ml/default.nix
new file mode 100644
index 000000000000..166126c6836d
--- /dev/null
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/to-ml/default.nix
@@ -0,0 +1,15 @@
+{
+  lib,
+  mkGendarmeEncoder,
+  ppx_marshal_ext,
+  toml,
+}:
+
+mkGendarmeEncoder {
+  propagatedBuildInputs = [
+    ppx_marshal_ext
+    toml
+  ];
+
+  meta.description = "Marshal OCaml data structures to TOML";
+}
diff --git a/pkgs/development/ocaml-modules/gendarme/encoders/toml/default.nix b/pkgs/development/ocaml-modules/gendarme/encoders/toml/default.nix
index 166126c6836d..dd1eb8ea42b8 100644
--- a/pkgs/development/ocaml-modules/gendarme/encoders/toml/default.nix
+++ b/pkgs/development/ocaml-modules/gendarme/encoders/toml/default.nix
@@ -2,14 +2,14 @@
   lib,
   mkGendarmeEncoder,
   ppx_marshal_ext,
-  toml,
+  gendarme-otoml,
 }:
 
 mkGendarmeEncoder {
   propagatedBuildInputs = [
     ppx_marshal_ext
-    toml
+    gendarme-otoml
   ];
 
-  meta.description = "Marshal OCaml data structures to TOML";
+  meta.description = "Metapackage for TOML marshalling using Gendarme";
 }
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3e58b02dcdf9..b5ca0453d7a3 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -757,14 +757,22 @@ let
 
         gendarme = callPackage ../development/ocaml-modules/gendarme { };
 
+        gendarme-cbor = callPackage ../development/ocaml-modules/gendarme/encoders { type = "cbor"; };
+
         gendarme-csv = callPackage ../development/ocaml-modules/gendarme/encoders { type = "csv"; };
 
         gendarme-ezjsonm = callPackage ../development/ocaml-modules/gendarme/encoders { type = "ezjsonm"; };
 
         gendarme-json = callPackage ../development/ocaml-modules/gendarme/encoders { type = "json"; };
 
+        gendarme-msgpack = callPackage ../development/ocaml-modules/gendarme/encoders { type = "msgpack"; };
+
+        gendarme-otoml = callPackage ../development/ocaml-modules/gendarme/encoders { type = "otoml"; };
+
         gendarme-toml = callPackage ../development/ocaml-modules/gendarme/encoders { type = "toml"; };
 
+        gendarme-to-ml = callPackage ../development/ocaml-modules/gendarme/encoders { type = "to-ml"; };
+
         gendarme-yaml = callPackage ../development/ocaml-modules/gendarme/encoders { type = "yaml"; };
 
         gendarme-yojson = callPackage ../development/ocaml-modules/gendarme/encoders { type = "yojson"; };
