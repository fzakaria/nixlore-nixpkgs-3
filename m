From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] torchvision: 0.2.1 -> 0.5.0
Date: Sat, 07 Mar 2020 17:36:13 +0000
Message-ID: <82000.patch.3640f21bf18d@nixpkgs.nixlore.dev>
In-Reply-To: <82000@nixpkgs.nixlore.dev>
References: <82000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82000/commits/3640f21bf18d3bf8b34ae3f9ab3a44138976d7e4
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchvision/default.nix    | 27 +++++++++++++++----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index 4d3715790996..05a472663461 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -1,5 +1,6 @@
 { buildPythonPackage
 , fetchPypi
+, python
 , six
 , numpy
 , pillow
@@ -7,16 +8,31 @@
 , lib
 }:
 
-buildPythonPackage rec {
-  version = "0.2.1";
-  pname   = "torchvision";
+let
+  cpython = "cp${python.sourceVersion.major}${python.sourceVersion.minor}";
+
+  sha256 = {
+    cp27 = "0fvj41zlrsd1bhhlypdzip34a67bx0915r1dcvi1rnfq979h0d9j";
+    cp35 = "0yz4kgbyrc6k6hh0vf8y9zdj2wyaasns1f9rzmmcz84kzwbvm1cy";
+    cp36 = "1mjy0aqdziwinj5iqz24p8z19glfavmp4ngzmwchg733pwqx98zy";
+    cp37 = "1zmgwnhsr0ackr2h9cpp5yw3y13pp7fj76zb11jkalpb158fr5m6";
+    cp38 = "11bsx74m0aly54j9c2ab5bjf7fk89hlr8v1scfi5wb6y779m8hxa";
+  }."${cpython}";
+in buildPythonPackage rec {
+  pname = "torchvision";
+  version = "0.5.0";
 
   format = "wheel";
 
   src = fetchPypi {
-    inherit pname version;
+    inherit pname version sha256;
     format = "wheel";
-    sha256 = "18gvdabkmzfjg47ns0lw38mf85ry28nq1mas5rzlwvb4l5zmw2ms";
+
+    python = cpython;
+    abi = if cpython == "cp38"
+      then cpython
+      else "${cpython}m";
+    platform = "manylinux1_x86_64";
   };
 
   propagatedBuildInputs = [ six numpy pillow pytorch ];
@@ -25,6 +41,7 @@ buildPythonPackage rec {
     description = "PyTorch vision library";
     homepage    = "https://pytorch.org/";
     license     = lib.licenses.bsd3;
+    platforms   = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [ ericsagnes ];
   };
 }
