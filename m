From: "betaboon" <betaboon@0x80.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] pythonPackages.pyjwkest: init at 1.3.2
Date: Fri, 12 May 2017 19:03:05 +0000
Message-ID: <25744.patch.35384d59089f@nixpkgs.nixlore.dev>
In-Reply-To: <25744@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744/commits/35384d59089f4a5b94c4456cd7f896f05f2f65dd
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyjwkest/default.nix       | 23 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyjwkest/default.nix

diff --git a/pkgs/development/python-modules/pyjwkest/default.nix b/pkgs/development/python-modules/pyjwkest/default.nix
new file mode 100644
index 000000000000..36cbb973df11
--- /dev/null
+++ b/pkgs/development/python-modules/pyjwkest/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, lib, buildPythonPackage, fetchPypi,
+  future, pycryptodomex, pytest, requests, six
+}:
+
+buildPythonPackage rec {
+  pname = "pyjwkest";
+  name = "${pname}-${version}";
+  version = "1.3.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "11rrswsmma3wzi2qnmq929323yc6i9fkjsv8zr7b3vajd72yr49d";
+  };
+
+  buildInputs = [ pytest ];
+  propagatedBuildInputs = [ future pycryptodomex requests six ];
+
+  meta = {
+    description = "Implementation of JWT, JWS, JWE and JWK";
+    homepage = https://github.com/rohe/pyjwkest;
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6a15d32b43e..dd8e11788444 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16313,6 +16313,7 @@ in {
 
   psd-tools = callPackage ../development/python-modules/psd-tools { };
 
+  pyjwkest = callPackage ../development/python-modules/pyjwkest { };
 
   osc = buildPythonPackage {
     name = "osc-0.156.0-16-g9e6d1a5";
