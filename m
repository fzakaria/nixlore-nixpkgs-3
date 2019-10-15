From: "Matthew Glazar" <strager.nds@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.twitch-python: init at 0.0.17
Date: Tue, 15 Oct 2019 05:02:29 +0000
Message-ID: <71166.patch.a1d215635084@nixpkgs.nixlore.dev>
In-Reply-To: <71166@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166/commits/a1d215635084cce9300aeabd230c84cc54d27f58
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to add Twitch-Chat-Downloader to Nixpkgs. Twitch-Chat-Downloader
depends on the twitch-python package. Add its dependency.
---
 .../python-modules/twitch-python/default.nix  | 32 +++++++++++++++++++
 .../twitch-python/setup-no-pipenv.patch       | 25 +++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/twitch-python/default.nix
 create mode 100644 pkgs/development/python-modules/twitch-python/setup-no-pipenv.patch

diff --git a/pkgs/development/python-modules/twitch-python/default.nix b/pkgs/development/python-modules/twitch-python/default.nix
new file mode 100644
index 000000000000..8b60a5b5916f
--- /dev/null
+++ b/pkgs/development/python-modules/twitch-python/default.nix
@@ -0,0 +1,32 @@
+{ buildPythonPackage
+, fetchPypi
+, lib
+, pythonOlder
+, requests
+, responses
+, rx
+}:
+
+buildPythonPackage rec {
+  pname = "twitch-python";
+  version = "0.0.17";
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "11cfvj2smq6nqyngdlwkdzq6ikcb2wadzavigbd83fma9v714x0k";
+  };
+
+  patches = [ ./setup-no-pipenv.patch ];
+
+  propagatedBuildInputs =  [ requests rx ];
+  checkInputs = [ responses ];
+
+  meta = with lib; {
+    description = "Object-oriented Twitch API for Python developers";
+    homepage = "https://github.com/PetterKraabol/Twitch-Python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ strager ];
+  };
+}
diff --git a/pkgs/development/python-modules/twitch-python/setup-no-pipenv.patch b/pkgs/development/python-modules/twitch-python/setup-no-pipenv.patch
new file mode 100644
index 000000000000..611afa9a6914
--- /dev/null
+++ b/pkgs/development/python-modules/twitch-python/setup-no-pipenv.patch
@@ -0,0 +1,25 @@
+diff --git a/setup.py b/setup.py
+index ecb8f0d..4201bac 100644
+--- a/setup.py
++++ b/setup.py
+@@ -2,17 +2,15 @@
+
+ import os
+
+-from pipenv.project import Project
+-from pipenv.utils import convert_deps_to_pip
+ from setuptools import setup, find_packages
+
+ this_directory = os.path.abspath(os.path.dirname(__file__))
+ with open(os.path.join(this_directory, 'readme.md'), encoding='utf-8') as f:
+     readme = f.read()
+
+-pipfile = Project(chdir=False).parsed_pipfile
+-requirements = convert_deps_to_pip(pipfile['packages'], r=False)
+-test_requirements = convert_deps_to_pip(pipfile['dev-packages'], r=False)
++requirements = ['requests', 'rx>=3.0.0']
++test_requirements = ['pipenv', 'twine', 'pytest-cov', 'pytest', 'responses', 'wheel']
++
+ setup_requirements = ['pipenv', 'setuptools']
+
+ setup(
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 513b5876bf0f..064562ec28b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5943,6 +5943,8 @@ in {
 
   twisted = callPackage ../development/python-modules/twisted { };
 
+  twitch-python = callPackage ../development/python-modules/twitch-python { };
+
   txtorcon = callPackage ../development/python-modules/txtorcon { };
 
   tzlocal = callPackage ../development/python-modules/tzlocal { };
