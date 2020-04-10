From: "Drew Risinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.retworkx: convert to PyPi
Date: Fri, 10 Apr 2020 22:05:31 +0000
Message-ID: <84945.patch.8555157a97f1@nixpkgs.nixlore.dev>
In-Reply-To: <84945@nixpkgs.nixlore.dev>
References: <84945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84945/commits/8555157a97f1049788ec2fc582a48c83d9240e89
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/retworkx/default.nix       | 67 ++++++++++---------
 1 file changed, 36 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/retworkx/default.nix b/pkgs/development/python-modules/retworkx/default.nix
index a9b01b7ce980..91aee3c5da22 100644
--- a/pkgs/development/python-modules/retworkx/default.nix
+++ b/pkgs/development/python-modules/retworkx/default.nix
@@ -2,49 +2,49 @@
 , lib
 , rustPlatform
 , buildPythonPackage
-, fetchFromGitHub
-# , fetchPypi
+# , fetchFromGitHub
+, fetchPypi
 # , setuptools-rust
   # Check inputs
 , pytestCheckHook
 }:
 
-let
-  pn = "retworkx";
-  v = "0.3.3";
-  src-raw = fetchFromGitHub {
-    owner = "Qiskit";
-    repo = "retworkx";
-    rev = v;
-    sha256 = "160w5vkzrl5rzcrdwhjq820i5lmc527m6hg0kxx0k6n2bz9qn26g";
-  };
+# let
+#   pn = "retworkx";
+#   v = "0.3.3";
+#   src-raw = fetchFromGitHub {
+#     owner = "Qiskit";
+#     repo = "retworkx";
+#     rev = v;
+#     sha256 = "160w5vkzrl5rzcrdwhjq820i5lmc527m6hg0kxx0k6n2bz9qn26g";
+#   };
 
-  retworkx-rs = rustPlatform.buildRustPackage {
-    pname = pn;
-    version = v;
+#   retworkx-rs = rustPlatform.buildRustPackage {
+#     pname = pn;
+#     version = v;
 
-    src = src-raw;
-    cargoPatches = [ ./cargo-lock.patch ];
-    cargoSha256 = "1hkidvyyw2p75x1xk98fl023sm1fpjihssqsg839bi5m09hj0sd4";
-  };
+#     src = src-raw;
+#     cargoPatches = [ ./cargo-lock.patch ];
+#     cargoSha256 = "1hkidvyyw2p75x1xk98fl023sm1fpjihssqsg839bi5m09hj0sd4";
+#   };
 
-in
+# in
 buildPythonPackage rec {
   pname = "retworkx";
   version = "0.3.3";
-  # format = "wheel";
+  format = "wheel";
 
-  src = src-raw;
-  # src = fetchPypi {
-  #   inherit pname version format;
-  #   python = "cp37";
-  #   abi = "cp37m";
-  #   platform = "manylinux2010_x86_64";
-  #   sha256 = "1gbz7sh9i4h41xs9c40lixfdigmvfykkgxgzwsrs8v0smx20dczy";
-  # };
+  # src = src-raw;
+  src = fetchPypi {
+    inherit pname version format;
+    python = "cp37";
+    # abi = "cp37m";
+    platform = "manylinux2010_x86_64";
+    sha256 = "1gbz7sh9i4h41xs9c40lixfdigmvfykkgxgzwsrs8v0smx20dczy";
+  };
 
   buildInputs = [
-    retworkx-rs
+    # retworkx-rs
   ];
 
   propagatedBuildInputs = [
@@ -53,8 +53,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "retworkx" ];
 
-  checkInputs = [ pytestCheckHook ];
-  dontUseSetuptoolsCheck = true;
+  # checkInputs = [ pytestCheckHook ];
+  # dontUseSetuptoolsCheck = true;
+
+  checkPhase = ''
+    python -c "import retworkx; retworkx.PyDAG()"
+    echo "Retworkx basic usage check succeeded"
+  '';
 
   meta = with lib; {
     description = "A python graph library implemented in Rust.";
