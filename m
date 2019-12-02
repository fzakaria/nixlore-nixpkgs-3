From: "Alexandre Esteves" <alexandre.fmp.esteves@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Rename file
Date: Mon, 02 Dec 2019 06:05:12 +0000
Message-ID: <74818.patch.c5298c943eb3@nixpkgs.nixlore.dev>
In-Reply-To: <74818@nixpkgs.nixlore.dev>
References: <74818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74818/commits/c5298c943eb3903cef0497ef1f45e6480e6ba3e2
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/irmin/1.4.nix  | 29 +++++++++++++++++++
 .../ocaml-modules/irmin/default.nix           | 29 -------------------
 2 files changed, 29 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/development/ocaml-modules/irmin/1.4.nix
 delete mode 100644 pkgs/development/ocaml-modules/irmin/default.nix

diff --git a/pkgs/development/ocaml-modules/irmin/1.4.nix b/pkgs/development/ocaml-modules/irmin/1.4.nix
new file mode 100644
index 000000000000..8c23e93b96ad
--- /dev/null
+++ b/pkgs/development/ocaml-modules/irmin/1.4.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, buildDunePackage, ocaml
+, astring, cstruct, fmt, hex, jsonm, logs, ocaml_lwt, ocamlgraph, uri
+}:
+
+buildDunePackage rec {
+  pname = "irmin";
+  version = "1.4.0";
+
+  minimumOCamlVersion = "4.03";
+
+  src = fetchFromGitHub {
+    owner = "mirage";
+    repo = pname;
+    rev = version;
+    sha256 = "0f272h9d0hs0wn5m30348wx7vz7524yk40wx5lx895vv3r3p7q7c";
+  };
+
+  propagatedBuildInputs = [ astring cstruct fmt hex jsonm logs ocaml_lwt ocamlgraph uri ];
+
+  doCheck = true;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/mirage/irmin;
+    description = "Irmin, a distributed database that follows the same design principles as Git";
+    license = licenses.isc;
+    inherit (ocaml.meta) platforms;
+    maintainers = [ maintainers.alexfmpe ];
+  };
+}
diff --git a/pkgs/development/ocaml-modules/irmin/default.nix b/pkgs/development/ocaml-modules/irmin/default.nix
deleted file mode 100644
index 8c23e93b96ad..000000000000
--- a/pkgs/development/ocaml-modules/irmin/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ stdenv, fetchFromGitHub, buildDunePackage, ocaml
-, astring, cstruct, fmt, hex, jsonm, logs, ocaml_lwt, ocamlgraph, uri
-}:
-
-buildDunePackage rec {
-  pname = "irmin";
-  version = "1.4.0";
-
-  minimumOCamlVersion = "4.03";
-
-  src = fetchFromGitHub {
-    owner = "mirage";
-    repo = pname;
-    rev = version;
-    sha256 = "0f272h9d0hs0wn5m30348wx7vz7524yk40wx5lx895vv3r3p7q7c";
-  };
-
-  propagatedBuildInputs = [ astring cstruct fmt hex jsonm logs ocaml_lwt ocamlgraph uri ];
-
-  doCheck = true;
-
-  meta = with stdenv.lib; {
-    homepage = https://github.com/mirage/irmin;
-    description = "Irmin, a distributed database that follows the same design principles as Git";
-    license = licenses.isc;
-    inherit (ocaml.meta) platforms;
-    maintainers = [ maintainers.alexfmpe ];
-  };
-}
