From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] [WIP] papis: init at 0.5.0
Date: Sun, 17 Dec 2017 14:34:48 +0000
Message-ID: <32760.patch.14424803c0be@nixpkgs.nixlore.dev>
In-Reply-To: <32760@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760/commits/14424803c0be4c23ce75c2f72e6069aab2bc9a67
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/papis/default.nix | 41 ++++++++++++++++++++++
 pkgs/top-level/python-packages.nix         |  1 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/office/papis/default.nix

diff --git a/pkgs/applications/office/papis/default.nix b/pkgs/applications/office/papis/default.nix
new file mode 100644
index 000000000000..008027895344
--- /dev/null
+++ b/pkgs/applications/office/papis/default.nix
@@ -0,0 +1,41 @@
+{ lib, fetchFromGitHub, python3Packages, pkgs }:
+
+python3Packages.buildPythonPackage rec {
+  name = "papis-${version}";
+  version = "v0.5.0";
+
+  src = fetchFromGitHub {
+    owner = "alejandrogallo";
+    repo = "papis";
+    rev = version;
+    sha256 = "03j4v40n93jg3bjh9rqvh4fvkms3hdbbdx9ncviq9s92n2ykwkin";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    papis-python-rofi
+    requests
+    argcomplete
+    pyparsing
+    configparser
+    arxiv2bib
+    pyyaml
+    chardet
+    beautifulsoup4
+    vobject
+    prompt_toolkit
+    bibtexparser
+    unidecode
+    pyparser
+    python_magic
+    pylibgen
+    urwid
+  ];
+
+  meta = {
+    description = "a powerful and highly extensible command-line based document and bibliography manager";
+    homepage    = https://github.com/alejandrogallo/papis;
+    license     = lib.licenses.gpl3;
+    maintainers = [ lib.maintainers.matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e90a6614a6fd..fd9ac9c6381b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6056,6 +6056,7 @@ in {
 
   paperwork-backend = callPackage ../applications/office/paperwork/backend.nix { };
 
+  papis = callPackage ../applications/office/papis { };
 
   papis-python-rofi = callPackage ../development/python-modules/papis-python-rofi { };
 
