From: "Brandon Elam Barker" <beb82@cornell.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adding new package: pyre-check (untested)
Date: Sun, 20 May 2018 11:41:31 +0000
Message-ID: <40809.patch.90b135dd947b@nixpkgs.nixlore.dev>
In-Reply-To: <40809@nixpkgs.nixlore.dev>
References: <40809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40809/commits/90b135dd947b98446433989ddb8c29b49dc9baac
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pyre-check/default.nix | 37 +++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/development/tools/pyre-check/default.nix

diff --git a/pkgs/development/tools/pyre-check/default.nix b/pkgs/development/tools/pyre-check/default.nix
new file mode 100644
index 000000000000..752aa16b642a
--- /dev/null
+++ b/pkgs/development/tools/pyre-check/default.nix
@@ -0,0 +1,37 @@
+{stdenv, lib, fetchFromGitHub, ocaml, makeWrapper}:
+
+stdenv.mkDerivation (rec {
+
+  name = "pyre-check";
+  version = "0.0.6";
+
+  src = fetchFromGitHub {
+    inherit repo;
+    owner = "facebook";
+    rev = "${version}";
+    sha256 = "0q7f5iin7ilkhs2zgkk527ryw9x1r6pnzgy1lc4d3j3vg6ifhcgc";
+  };
+
+  buildInputs = [ ocaml makeWrapper ];
+
+  buildPhase = ''
+    ./scripts/setup.sh --local
+    make
+  '';
+
+  checkPhase = ''
+    make test
+    make python_tests
+  '';
+  
+  # installPhase = ''
+  # '';
+
+  meta = {
+    homepage = https://pyre-check.org/;
+    description = "A performant type-checker for Python 3";
+    license = stdenv.lib.licenses.mit;
+    platforms = with stdenv.lib.platforms; unix;
+  };
+
+})
