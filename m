From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] torchvision: build from source
Date: Sat, 07 Mar 2020 17:36:14 +0000
Message-ID: <82000.patch.74377ee63b41@nixpkgs.nixlore.dev>
In-Reply-To: <82000@nixpkgs.nixlore.dev>
References: <82000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82000/commits/74377ee63b4167aff6f0c9d54b818939787dcf79
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchvision/default.nix    | 38 ++++++++-----------
 1 file changed, 15 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/torchvision/default.nix b/pkgs/development/python-modules/torchvision/default.nix
index 05a472663461..408a2a11b87b 100644
--- a/pkgs/development/python-modules/torchvision/default.nix
+++ b/pkgs/development/python-modules/torchvision/default.nix
@@ -1,40 +1,32 @@
 { buildPythonPackage
-, fetchPypi
+, isPy3k
+, fetchFromGitHub
 , python
+, which
 , six
 , numpy
 , pillow
 , pytorch
 , lib
+, enableCUDA ? false
+, cudatoolkit ? null
 }:
 
-let
-  cpython = "cp${python.sourceVersion.major}${python.sourceVersion.minor}";
-
-  sha256 = {
-    cp27 = "0fvj41zlrsd1bhhlypdzip34a67bx0915r1dcvi1rnfq979h0d9j";
-    cp35 = "0yz4kgbyrc6k6hh0vf8y9zdj2wyaasns1f9rzmmcz84kzwbvm1cy";
-    cp36 = "1mjy0aqdziwinj5iqz24p8z19glfavmp4ngzmwchg733pwqx98zy";
-    cp37 = "1zmgwnhsr0ackr2h9cpp5yw3y13pp7fj76zb11jkalpb158fr5m6";
-    cp38 = "11bsx74m0aly54j9c2ab5bjf7fk89hlr8v1scfi5wb6y779m8hxa";
-  }."${cpython}";
-in buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "torchvision";
   version = "0.5.0";
 
-  format = "wheel";
-
-  src = fetchPypi {
-    inherit pname version sha256;
-    format = "wheel";
-
-    python = cpython;
-    abi = if cpython == "cp38"
-      then cpython
-      else "${cpython}m";
-    platform = "manylinux1_x86_64";
+  src = fetchFromGitHub {
+    owner = "pytorch";
+    repo = "vision";
+    rev = "v${version}";
+    sha256 = "1q4mik66scnqfdvyi46h5py27jk6dx5vkb3g6kz7d0xbcjv9866m";
   };
 
+  # manually check compatibility
+  PYTORCH_VERSION = pytorch.version;
+  nativeBuildInputs = [ which ]
+    ++ lib.optionals enableCUDA [ cudatoolkit ];
   propagatedBuildInputs = [ six numpy pillow pytorch ];
 
   meta = {
