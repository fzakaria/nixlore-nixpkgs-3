From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] moved papis to python-modules
Date: Sat, 06 Apr 2019 14:22:46 +0000
Message-ID: <59070.patch.6f495d7e98a1@nixpkgs.nixlore.dev>
In-Reply-To: <59070@nixpkgs.nixlore.dev>
References: <59070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59070/commits/6f495d7e98a132f8b07b1e48b6ca895d70e3dd2d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/papis/default.nix          | 44 +++++++++++++++++++
 pkgs/tools/misc/papis/default.nix             | 44 -------------------
 pkgs/top-level/python-packages.nix            |  2 +-
 3 files changed, 45 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/development/python-modules/papis/default.nix
 delete mode 100644 pkgs/tools/misc/papis/default.nix

diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
new file mode 100644
index 000000000000..891b5a2a53c4
--- /dev/null
+++ b/pkgs/development/python-modules/papis/default.nix
@@ -0,0 +1,44 @@
+{ lib, fetchFromGitHub, fetchpatch
+, python3, xdg_utils
+}:
+
+python3.pkgs.buildPythonPackage rec {
+  pname = "papis";
+  version = "0.8.2";
+
+  # Missing tests on Pypi
+  src = fetchFromGitHub {
+    owner = "papis";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "0sa4hpgjvqkjcmp9bjr27b5m5jg4pfspdc8nf1ny80sr0kzn72hb";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    requests filetype pyparsing configparser arxiv2bib
+    pyyaml chardet beautifulsoup4 colorama bibtexparser
+    pylibgen click python-slugify habanero isbnlib
+    prompt_toolkit pygments
+    # optional dependencies
+    jinja2 whoosh
+  ];
+
+  checkInputs = (with python3.pkgs; [
+    pytest
+  ]) ++ [
+    xdg_utils
+  ];
+
+  # most of the downloader tests and 4 other tests require a network connection
+  checkPhase = ''
+    HOME=$(mktemp -d) pytest papis tests --ignore tests/downloaders \
+      -k "not test_get_data and not test_doi_to_data and not test_general and not get_document_url"
+  '';
+
+  meta = {
+    description = "Powerful command-line document and bibliography manager";
+    homepage = http://papis.readthedocs.io/en/latest/;
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.nico202 ];
+  };
+}
diff --git a/pkgs/tools/misc/papis/default.nix b/pkgs/tools/misc/papis/default.nix
deleted file mode 100644
index 891b5a2a53c4..000000000000
--- a/pkgs/tools/misc/papis/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib, fetchFromGitHub, fetchpatch
-, python3, xdg_utils
-}:
-
-python3.pkgs.buildPythonPackage rec {
-  pname = "papis";
-  version = "0.8.2";
-
-  # Missing tests on Pypi
-  src = fetchFromGitHub {
-    owner = "papis";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0sa4hpgjvqkjcmp9bjr27b5m5jg4pfspdc8nf1ny80sr0kzn72hb";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    requests filetype pyparsing configparser arxiv2bib
-    pyyaml chardet beautifulsoup4 colorama bibtexparser
-    pylibgen click python-slugify habanero isbnlib
-    prompt_toolkit pygments
-    # optional dependencies
-    jinja2 whoosh
-  ];
-
-  checkInputs = (with python3.pkgs; [
-    pytest
-  ]) ++ [
-    xdg_utils
-  ];
-
-  # most of the downloader tests and 4 other tests require a network connection
-  checkPhase = ''
-    HOME=$(mktemp -d) pytest papis tests --ignore tests/downloaders \
-      -k "not test_get_data and not test_doi_to_data and not test_general and not get_document_url"
-  '';
-
-  meta = {
-    description = "Powerful command-line document and bibliography manager";
-    homepage = http://papis.readthedocs.io/en/latest/;
-    license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.nico202 ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0ffab32b54a5..cc53877ffb2a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2124,7 +2124,7 @@ in {
 
   paperwork-backend = callPackage ../applications/office/paperwork/backend.nix { };
 
-  papis = callPackage ../tools/misc/papis { };
+  papis = callPackage ../development/python-modules/papis { };
 
   papis-python-rofi = callPackage ../development/python-modules/papis-python-rofi { };
 
