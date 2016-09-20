From: "Stewart Mackenzie" <setori88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.ocplib-json-typed: init at 0.4
Date: Tue, 20 Sep 2016 08:59:25 +0000
Message-ID: <18779.patch.64b86a8b3579@nixpkgs.nixlore.dev>
In-Reply-To: <18779@nixpkgs.nixlore.dev>
References: <18779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18779/commits/64b86a8b357903274fc315df55cf472df9b0baec
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocplib-json-typed/default.nix             | 25 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ocplib-json-typed/default.nix

diff --git a/pkgs/development/ocaml-modules/ocplib-json-typed/default.nix b/pkgs/development/ocaml-modules/ocplib-json-typed/default.nix
new file mode 100644
index 000000000000..e9c531abd60f
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ocplib-json-typed/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchgit, ocaml, findlib, ocplib-endian, uri }:
+
+let version = "0.4"; in
+
+stdenv.mkDerivation {
+  name = "ocaml-ocplib-json-typed-${version}";
+
+  src = fetchgit {
+    url = "https://github.com/OCamlPro/ocplib-json-typed.git";
+    rev = "09225b02e0cb9cb16868acc7c35ae1b4fc6daafb";
+    sha256 = "0nk68qzl953pkahvg92xshn9ax218sd5fz8rxb3nwa1qsjd0dimz";
+  };
+
+  buildInputs = [ ocaml findlib ocplib-endian uri];
+
+  createFindlibDestdir = true;
+
+  meta = {
+    description = "Libraries for reliable manipulation JSON objects";
+    homepage = https://github.com/OCamlPro/ocplib-json-typed;
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = ocaml.meta.platforms or [];
+    maintainers = with stdenv.lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 693f00405155..b71ffab13fcd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5365,6 +5365,8 @@ in
 
     ocplib-endian = callPackage ../development/ocaml-modules/ocplib-endian { };
 
+    ocplib-json-typed = callPackage ../development/ocaml-modules/ocplib-json-typed { };
+
     ocsigen_server = callPackage ../development/ocaml-modules/ocsigen-server { };
 
     ojquery = callPackage ../development/ocaml-modules/ojquery { };
