From: "Assassinkin" <iuns@outlook.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] initial commit
Date: Sat, 19 May 2018 13:02:42 +0000
Message-ID: <40767.patch.5fea6740e5ba@nixpkgs.nixlore.dev>
In-Reply-To: <40767@nixpkgs.nixlore.dev>
References: <40767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40767/commits/5fea6740e5baf10bc65589ef13407af8c890f6cf
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ModernGL/default.nix       | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++-
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/ModernGL/default.nix

diff --git a/pkgs/development/python-modules/ModernGL/default.nix b/pkgs/development/python-modules/ModernGL/default.nix
new file mode 100644
index 000000000000..40e3f1e95616
--- /dev/null
+++ b/pkgs/development/python-modules/ModernGL/default.nix
@@ -0,0 +1,32 @@
+{  buildPythonPackage, python, glibcLocales, fetchPypi, sphinx }:
+
+buildPythonPackage rec {
+  pname = "ModernGL";
+  version = "4.1.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "290ae98a8f5d3ff7b32418d5f8c25e3800abc7985327053e15aeeb5b88a4d56d";
+  };
+
+  #LC_ALL = "en_US.utf-8";
+
+  # ipaddress is part of the standard library of Python 3.3+
+  #prePatch = lib.optionalString (!pythonOlder "3.3") ''
+  #  substituteInPlace requirements.txt \
+  #    --replace "ipaddress" ""
+  #'';
+
+  #nativeBuildInputs = [ glibcLocales ];
+  propagatedBuildInputs = [ sphinx ];
+
+  # Taken from .travis.yml
+ # checkPhase = ''
+ #   ${python.interpreter} tests/test_main.py
+ #   ${python.interpreter} -m mailparser -v
+ #   ${python.interpreter} -m mailparser -h
+ #   ${python.interpreter} -m mailparser -f tests/mails/mail_malformed_3 -j
+ #   cat tests/mails/mail_malformed_3 | ${python.interpreter} -m mailparser -k -j
+ # '';
+
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ca5cfb677a2e..78456efe76f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -277,7 +277,9 @@ in {
 
   logster = callPackage ../development/python-modules/logster { };
 
-  mail-parser = callPackage ../development/python-modules/mail-parser {  };
+  mail-parser = callPackage ../development/python-modules/mail-parser { };
+
+  ModernGL = callPackage ../development/python-modules/ModernGL { };
 
   mpi4py = callPackage ../development/python-modules/mpi4py {
     mpi = pkgs.openmpi;
