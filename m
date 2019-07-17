From: "Wael M. Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] pythonPackages.pycryptodomex: 3.7.3 -> 3.8.2
Date: Wed, 17 Jul 2019 01:39:35 +0000
Message-ID: <64962.patch.55c978c94e1f@nixpkgs.nixlore.dev>
In-Reply-To: <64962@nixpkgs.nixlore.dev>
References: <64962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64962/commits/55c978c94e1fc419f7a2bbe46b537f8dbe7d38c0
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycryptodomex/default.nix         | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pycryptodomex/default.nix b/pkgs/development/python-modules/pycryptodomex/default.nix
index 62613c747654..9dd82e726104 100644
--- a/pkgs/development/python-modules/pycryptodomex/default.nix
+++ b/pkgs/development/python-modules/pycryptodomex/default.nix
@@ -2,16 +2,16 @@
 
 buildPythonPackage rec {
   pname = "pycryptodomex";
-  version = "3.7.3";
+  version = "3.8.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "01qnl81s8qdmkmwindvcz8zk05bbhk5iin3hppwbbimxdfpia2z5";
+  };
 
   meta = {
     description = "A self-contained cryptographic library for Python";
     homepage = https://www.pycryptodome.org;
     license = lib.licenses.bsd2;
   };
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "b70fe991564e178af02ccf89435a8f9e8d052707a7c4b95bf6027cb785da3175";
-  };
 }
