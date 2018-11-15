From: "William Casarin" <jb55@jb55.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python: jsonrpcserver: init at 3.5.6
Date: Thu, 15 Nov 2018 02:42:04 +0000
Message-ID: <50382.patch.7715ba1d5c9f@nixpkgs.nixlore.dev>
In-Reply-To: <50382@nixpkgs.nixlore.dev>
References: <50382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50382/commits/7715ba1d5c9f4b9a8f98baaf025a86612b09cb62
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a newer version (4.0.0), but this one is required for spruned.

Signed-off-by: William Casarin <jb55@jb55.com>
---
 .../python-modules/jsonrpcserver/default.nix  | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/jsonrpcserver/default.nix

diff --git a/pkgs/development/python-modules/jsonrpcserver/default.nix b/pkgs/development/python-modules/jsonrpcserver/default.nix
new file mode 100644
index 000000000000..8792c16d76d1
--- /dev/null
+++ b/pkgs/development/python-modules/jsonrpcserver/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, buildPythonPackage, fetchPypi, pytest, jsonschema, funcsigs, apply-defaults, mypy, six
+}:
+
+buildPythonPackage rec {
+  pname = "jsonrpcserver";
+  version = "3.5.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "8442af3632ebf012c773aea78639e1ad3f605cda2ffcc58d6e4e34ecf8b4a167";
+  };
+
+  propagatedBuildInputs = [ apply-defaults jsonschema funcsigs six ];
+
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/bcb/jsonrpcserver;
+    description = "Process JSON-RPC requests in Python";
+    license = licenses.mit;
+    maintainers = with maintainers; [ jb55 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3d691a85dbd8..b8db0db924a4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1265,6 +1265,8 @@ in {
 
   jsonrpc-websocket = callPackage ../development/python-modules/jsonrpc-websocket { };
 
+  jsonrpcserver = callPackage ../development/python-modules/jsonrpcserver {};
+
   onkyo-eiscp = callPackage ../development/python-modules/onkyo-eiscp { };
 
   pyunifi = callPackage ../development/python-modules/pyunifi { };
