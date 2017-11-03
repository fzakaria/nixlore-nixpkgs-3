From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] json-rpc:init at 1.10.8
Date: Fri, 03 Nov 2017 10:57:53 +0000
Message-ID: <31180.patch.d3c14603d091@nixpkgs.nixlore.dev>
In-Reply-To: <31180@nixpkgs.nixlore.dev>
References: <31180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31180/commits/d3c14603d091a9ccfa86443c6808cc5979f1701d
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/json-rpc/default.nix       | 24 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/development/python-modules/json-rpc/default.nix

diff --git a/pkgs/development/python-modules/json-rpc/default.nix b/pkgs/development/python-modules/json-rpc/default.nix
new file mode 100644
index 000000000000..84238fff3310
--- /dev/null
+++ b/pkgs/development/python-modules/json-rpc/default.nix
@@ -0,0 +1,24 @@
+{ stdenv
+, buildPythonPackage
+, fetchPypi
+, nose
+, mock
+}:
+buildPythonPackage rec {
+
+  pname = "json-rpc";
+  version = "1.10.8";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1dfk8v2bcl0fjjyzbbqr0bybkqzngqa1ra8f40dyrshjsfc4mw11";
+  };
+
+  checkInputs = [ nose mock ];
+
+  meta = with stdenv.lib; {
+    homepage = http://github.com/pavlov99/json-rpc;
+    description = "JSON-RPC2.0 and JSON-RPC1.0 transport specification implementation";
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7868f7d7ff06..e5b08e9b6958 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3267,6 +3267,8 @@ in {
     };
   };
 
+  json-rpc = callPackage ../development/python-modules/json-rpc {};
+
   jsonrpclib = buildPythonPackage rec {
     name = "jsonrpclib-${version}";
     version = "0.1.7";
