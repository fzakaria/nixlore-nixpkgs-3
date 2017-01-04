From: "Peter Marheine" <peter@taricorp.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] guessit: 0.9.4 -> 2.0.4
Date: Wed, 04 Jan 2017 08:02:22 +0000
Message-ID: <21636.patch.4a7853d8cf5e@nixpkgs.nixlore.dev>
In-Reply-To: <21636@nixpkgs.nixlore.dev>
References: <21636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21636/commits/4a7853d8cf5e08d43d56502d28852c532dddf721
X-GitHub-Login: tari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fbd87a0a9e7..bc47b95f30f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12629,22 +12629,22 @@ in {
   };
 
   guessit = buildPythonPackage rec {
-    version = "0.9.4";
+    version = "2.0.4";
     name = "guessit-${version}";
     disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/g/guessit/${name}.tar.gz";
-      sha256 = "068d3dmyk4v04p2zna0340lsdnpkm10gyza62apd9akgjh9rfs48";
+      sha256 = "4f72e21fca9c294651abee26554e2ad778220d90a84f6e1195299a7ec17accb1";
     };
 
+    # Tests require more packages.
+    doCheck = false;
+    buildInputs = with self; [ pytestrunner ];
     propagatedBuildInputs = with self; [
-      dateutil_2_1 requests stevedore babelfish pyyaml
+      dateutil babelfish rebulk
     ];
 
-    # A unicode test fails
-    doCheck = false;
-
     meta = {
       homepage = http://pypi.python.org/pypi/guessit;
       license = licenses.lgpl3;
