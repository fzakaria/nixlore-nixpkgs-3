From: "Markus Schmidl" <markus.schmidl@mailbox.tu-dresden.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pythonPackages.rcfile: init at 0.1.4
Date: Thu, 10 Oct 2019 18:36:20 +0000
Message-ID: <70925.patch.9418377f4ff0@nixpkgs.nixlore.dev>
In-Reply-To: <70925@nixpkgs.nixlore.dev>
References: <70925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70925/commits/9418377f4ff065d7e6c6cea4a1fd7b5f6fc7bc8c
X-GitHub-Login: marenz2569
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rcfile/default.nix         | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/rcfile/default.nix

diff --git a/pkgs/development/python-modules/rcfile/default.nix b/pkgs/development/python-modules/rcfile/default.nix
new file mode 100644
index 000000000000..0435628023e5
--- /dev/null
+++ b/pkgs/development/python-modules/rcfile/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchPypi, buildPythonPackage
+, pythonOlder, isPy3k
+, nose }:
+
+buildPythonPackage rec {
+  pname = "rcfile";
+  version = "0.1.4";
+
+  disabled = pythonOlder "2.6" || (isPy3k && pythonOlder "3.3");
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ycbbzx3lshdjjin1lnypknhk7iy2vhr1z7g31y2g9l23dzapg91";
+  };
+
+  checkInputs = [ nose ];
+
+  meta = with stdenv.lib; {
+    description = "Configuration file loader for Python projects";
+    homepage = https://github.com/aequitas/rcfile;
+    license = licenses.mit;
+    maintainers = [ maintainers.marenz ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 670a7179bad9..6b94753fa520 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1162,6 +1162,8 @@ in {
 
   pyzufall = callPackage ../development/python-modules/pyzufall { };
 
+  rcfile = callPackage ../development/python-modules/rcfile { };
+
   rig = callPackage ../development/python-modules/rig { };
 
   rhpl = disabledIf isPy3k (callPackage ../development/python-modules/rhpl {});
