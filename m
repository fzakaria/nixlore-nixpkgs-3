From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocaml-ppx_tools: init at 0.99.2
Date: Tue, 27 Oct 2015 05:56:38 +0000
Message-ID: <10637.patch.62a7ba20c1d1@nixpkgs.nixlore.dev>
In-Reply-To: <10637@nixpkgs.nixlore.dev>
References: <10637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10637/commits/62a7ba20c1d1804b8d4b18c371112470ac6b0f73
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tools for authors of ppx rewriters

Homepage: https://github.com/alainfrisch/ppx_tools
---
 .../ocaml-modules/ppx_tools/default.nix       | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  5 +++++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/ppx_tools/default.nix

diff --git a/pkgs/development/ocaml-modules/ppx_tools/default.nix b/pkgs/development/ocaml-modules/ppx_tools/default.nix
new file mode 100644
index 000000000000..4e99dcd1af45
--- /dev/null
+++ b/pkgs/development/ocaml-modules/ppx_tools/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchzip, ocaml, findlib }:
+
+stdenv.mkDerivation {
+  name = "ocaml-ppx_tools-0.99.2";
+  src = fetchzip {
+    url = https://github.com/alainfrisch/ppx_tools/archive/ppx_tools_0.99.2.tar.gz;
+    sha256 = "1m09r2sjcb37i4dyhpbk9n2wxkcvpib6bvairsird91fm9w0vqw7";
+  };
+
+  buildInputs = [ ocaml findlib ];
+
+  createFindlibDestdir = true;
+
+  meta = with stdenv.lib; {
+    description = "Tools for authors of ppx rewriters";
+    homepage = http://www.lexifi.com/ppx_tools;
+    license = licenses.mit;
+    platforms = ocaml.meta.platforms;
+    maintainers = with maintainers; [ vbgl ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc78dac5ee79..b3c501e1c542 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4624,6 +4624,11 @@ let
 
     pprint = callPackage ../development/ocaml-modules/pprint { };
 
+    ppx_tools =
+      if lib.versionAtLeast ocaml_version "4.02"
+      then callPackage ../development/ocaml-modules/ppx_tools {}
+      else null;
+
     pycaml = callPackage ../development/ocaml-modules/pycaml { };
 
     qcheck = callPackage ../development/ocaml-modules/qcheck {
