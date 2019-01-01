From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.uvloop: init at 0.11.3
Date: Tue, 01 Jan 2019 14:33:17 +0000
Message-ID: <53144.patch.b1562028165b@nixpkgs.nixlore.dev>
In-Reply-To: <53144@nixpkgs.nixlore.dev>
References: <53144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53144/commits/b1562028165b42f2bb5f122da8fa3b387a3f96ea
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../python-modules/uvloop/default.nix         | 29 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/uvloop/default.nix

diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
new file mode 100644
index 000000000000..51211e6fa490
--- /dev/null
+++ b/pkgs/development/python-modules/uvloop/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, buildPythonPackage, fetchPypi, pythonOlder
+, pkgs
+}:
+
+buildPythonPackage rec {
+  pname   = "uvloop";
+  version = "0.11.3";
+
+  disabled = pythonOlder "3.5";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1apis7yw1i78w8liigzj3kiwv4gb3xqzg4111qnvj1zalb844l7x";
+  };
+
+  buildInputs = [ pkgs.libuv ];
+  setupPyBuildFlags = [ "--use-system-libuv" ];
+
+  # tests seem to trigger some failure in the sandbox due to pipe requirements,
+  # and also requirements on e.g. psutils
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Python interface for libuv";
+    homepage    = https://github.com/saghul/pyuv;
+    license     = licenses.mit;
+    maintainers = with maintainers; [ thoughtpolice ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 532606222407..df8ed8491694 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5139,6 +5139,8 @@ in {
 
   importlib-resources = callPackage ../development/python-modules/importlib-resources {};
 
+  uvloop = callPackage ../development/python-modules/uvloop { };
+
 });
 
 in fix' (extends overrides packages)
