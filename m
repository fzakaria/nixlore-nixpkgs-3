From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.user-agents: init at 1.1.0
Date: Sun, 14 Jan 2018 13:11:05 +0000
Message-ID: <33855.patch.9121a973667a@nixpkgs.nixlore.dev>
In-Reply-To: <33855@nixpkgs.nixlore.dev>
References: <33855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33855/commits/9121a973667a407be156fafa95f0fc59927624ef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ua-parser/default.nix      | 23 ++++++++++++++++++
 .../python-modules/user-agents/default.nix    | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++++
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/ua-parser/default.nix
 create mode 100644 pkgs/development/python-modules/user-agents/default.nix

diff --git a/pkgs/development/python-modules/ua-parser/default.nix b/pkgs/development/python-modules/ua-parser/default.nix
new file mode 100644
index 000000000000..1b397f6c7379
--- /dev/null
+++ b/pkgs/development/python-modules/ua-parser/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildPythonPackage, fetchPypi, pyyaml }:
+
+buildPythonPackage rec {
+  pname = "ua-parser";
+  version = "0.7.3";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1p8siba0rnb5nsl354fd5fc4751d5ybw7hgnd56yn8dncxdb1bqa";
+  };
+
+  buildInputs = [ pyyaml ];
+
+  doCheck = false; # requires files from uap-core
+
+  meta = with stdenv.lib; {
+    description = "A python implementation of the UA Parser";
+    homepage = https://github.com/ua-parser/uap-python;
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/development/python-modules/user-agents/default.nix b/pkgs/development/python-modules/user-agents/default.nix
new file mode 100644
index 000000000000..6b14eebb310f
--- /dev/null
+++ b/pkgs/development/python-modules/user-agents/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, buildPythonPackage, fetchFromGitHub, ua-parser }:
+
+buildPythonPackage rec {
+  pname = "user-agents";
+  version = "1.1.0";
+
+  # PyPI is missing devices.json
+  src = fetchFromGitHub {
+    owner = "selwin";
+    repo = "python-user-agents";
+    rev = "v${version}";
+    sha256 = "14kxd780zhp8718xr1z63xffaj3bvxgr4pldh9sv943m4hvi0gw5";
+  };
+
+  propagatedBuildInputs = [ ua-parser ];
+
+  meta = with stdenv.lib; {
+    description = "A Python library to identify devices by parsing user agent strings";
+    homepage = https://github.com/selwin/python-user-agents;
+    license = licenses.mit;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ecda0c56cea8..197d4599b283 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18134,6 +18134,8 @@ in {
 
   u-msgpack-python = callPackage ../development/python-modules/u-msgpack-python { };
 
+  ua-parser = callPackage ../development/python-modules/ua-parser { };
+
   ukpostcodeparser = callPackage ../development/python-modules/ukpostcodeparser { };
 
   umalqurra = buildPythonPackage rec {
@@ -18354,6 +18356,8 @@ in {
     };
   };
 
+  user-agents = callPackage ../development/python-modules/user-agents { };
+
   pyuv = buildPythonPackage rec {
     name = "pyuv-1.2.0";
     disabled = isPyPy;  # see https://github.com/saghul/pyuv/issues/49
