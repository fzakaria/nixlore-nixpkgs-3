From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mbed-cli: 1.9.1 -> 1.10.2
Date: Mon, 16 Sep 2019 23:41:29 +0000
Message-ID: <68947.patch.d1b9c0121098@nixpkgs.nixlore.dev>
In-Reply-To: <68947@nixpkgs.nixlore.dev>
References: <68947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68947/commits/d1b9c0121098c04b92eff77574eba3365e5f9e3b
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mbed-cli/default.nix   | 40 +++++++++++++++++--
 .../tools/mbed-cli/fix-paths.patch            | 22 ++++++++++
 2 files changed, 59 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/tools/mbed-cli/fix-paths.patch

diff --git a/pkgs/development/tools/mbed-cli/default.nix b/pkgs/development/tools/mbed-cli/default.nix
index cd80a5ad9e6f..b1effacd59a3 100644
--- a/pkgs/development/tools/mbed-cli/default.nix
+++ b/pkgs/development/tools/mbed-cli/default.nix
@@ -1,22 +1,56 @@
-{ lib, python3Packages, git, mercurial }:
+{ lib, python3Packages, git, mercurial, substituteAll }:
 
 with python3Packages;
 
 buildPythonApplication rec {
   pname = "mbed-cli";
-  version = "1.9.1";
+  version = "1.10.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1228plh55id03qywsw0ai88ypdpbh9iz18jfcyhn21pci7mj77fv";
+    sha256 = "0d26rbsyx813i025wmppf020wab1ik20ndi4alnrkp2wzjb59p9n";
   };
 
+  nativeBuildInputs = [
+    git
+    mercurial
+  ];
+
+  propagatedBuildInputs = [
+    mbed-os-tools
+    pip
+    pyserial
+
+    # Some of mbed-os dependencies.
+    # `mbed update -v` still fails with:
+    #   [mbed] ERROR: Missing Python modules were not auto-installed.
+    #     The Mbed OS tools in this program require the following Python modules: mbed_cloud_sdk, mbed_ls, mbed_host_tests, mbed_greentea, manifest_tool, icetea, cmsis_pack_manager
+    #     You can install all missing modules by running "pip install -r requirements.txt" in "/tmp/test-mbed/mbed-os"
+    #     On Posix systems (Linux, etc) you might have to switch to superuser account or use "sudo"
+    click
+    jinja2
+    jsonschema
+    psutil
+    pycryptodome
+    pyelftools
+    pyusb
+    pyyaml
+  ];
+
   checkInputs = [
     git
     mercurial
     pytest
   ];
 
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      inherit mercurial git;
+      python = python.withPackages(ps: propagatedBuildInputs);
+    })
+  ];
+
   checkPhase = ''
     export GIT_COMMITTER_NAME=nixbld
     export EMAIL=nixbld@localhost
diff --git a/pkgs/development/tools/mbed-cli/fix-paths.patch b/pkgs/development/tools/mbed-cli/fix-paths.patch
new file mode 100644
index 000000000000..8d5356c95f2b
--- /dev/null
+++ b/pkgs/development/tools/mbed-cli/fix-paths.patch
@@ -0,0 +1,22 @@
+diff --git a/mbed/mbed.py b/mbed/mbed.py
+index 2edb549..d619918 100755
+--- a/mbed/mbed.py
++++ b/mbed/mbed.py
+@@ -56,13 +56,13 @@ from contextlib import contextmanager
+ ver = '1.10.2'
+ 
+ # Default paths to Mercurial and Git
+-hg_cmd = 'hg'
+-git_cmd = 'git'
++hg_cmd = '@mercurial@/bin/hg'
++git_cmd = '@git@/bin/git'
+ 
+ # override python command when running standalone Mbed CLI
+-python_cmd = sys.executable
++python_cmd = '@python@/bin/python'
+ if os.path.basename(python_cmd).startswith('mbed'):
+-    python_cmd = 'python'
++    python_cmd = '@python@/bin/python'
+ 
+ ignores = [
+     # Version control folders
