From: "Jethro Kuan" <jethrokuan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tflearn: 0.2.1 -> 0.3.2
Date: Wed, 05 Sep 2018 15:10:54 +0000
Message-ID: <46102.patch.bce01e6c8938@nixpkgs.nixlore.dev>
In-Reply-To: <46102@nixpkgs.nixlore.dev>
References: <46102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46102/commits/bce01e6c8938dec999dc27171e2148b34bf747a0
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ef8626d72ed..804fecd7be70 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16810,19 +16810,24 @@ EOF
   };
 
   tflearn = buildPythonPackage rec {
-    name = "tflearn-0.2.1";
+    version = "0.3.2";
+    name = "tflearn-${version}";
 
-    meta = {
-      description = "Deep learning library featuring a higher-level API for TensorFlow";
-      homepage    = "https://github.com/tflearn/tflearn";
-      license     = licenses.mit;
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/t/tflearn/${name}.tar.gz";
+      sha256 = "034lvbslcivyj64r4w6xmr90ckmyxmrnkka9kal50x4175h02n1z";
     };
 
+    buildInputs = with self; [ pytest ];
+
     propagatedBuildInputs = with self; [ scipy h5py pillow tensorflow ];
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/t/tflearn/${name}.tar.gz";
-      sha256 = "1n884c4j35409id2bncyj5fvmmfpdqj3pk6wrv0s1znnvs0lkii0";
+    doCheck = false;
+
+    meta = {
+      description = "Deep learning library featuring a higher-level API for TensorFlow";
+      homepage    = "https://github.com/tflearn/tflearn";
+      license     = licenses.mit;
     };
   };
 
