From: "Michiel Leenaars" <ml.software@leenaa.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pythonPackages.shutilwhich: init at 1.1.0
Date: Fri, 15 Feb 2019 00:37:28 +0000
Message-ID: <55797.patch.563fe319aea2@nixpkgs.nixlore.dev>
In-Reply-To: <55797@nixpkgs.nixlore.dev>
References: <55797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55797/commits/563fe319aea2c11d18f1e4254115ece5e6536de3
X-GitHub-Login: leenaars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shutilwhich/default.nix     | 18 ++++++++++++++++++
 pkgs/top-level/python-packages.nix             |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/development/python-modules/shutilwhich/default.nix

diff --git a/pkgs/development/python-modules/shutilwhich/default.nix b/pkgs/development/python-modules/shutilwhich/default.nix
new file mode 100644
index 000000000000..61908caf9de8
--- /dev/null
+++ b/pkgs/development/python-modules/shutilwhich/default.nix
@@ -0,0 +1,18 @@
+{ lib, buildPythonPackage, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "shutilwhich";
+  version = "1.1.0";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1ijdnvn101ixwhayd4x4khf73xwhj33vhyv1z8qgchhy8v33j7yv";
+  };
+
+  meta = with lib; {
+    homepage = https://github.com/mbr/shutilwhich;
+    description = "shutil.which for legacy below Python 3.3";
+    license = licenses.psfl;
+    maintainers = with maintainers; [ leenaars ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c81e74cb8ff..3d97d66d8e3e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -786,6 +786,8 @@ in {
 
   shellingham = callPackage ../development/python-modules/shellingham {};
 
+  shutilwhich = callPackage ../development/python-modules/shutilwhich {};
+
   simpleeval = callPackage ../development/python-modules/simpleeval { };
 
   singledispatch = callPackage ../development/python-modules/singledispatch { };
