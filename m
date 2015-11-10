From: "Samuel Rivas" <samuelrivas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boto3: 1.1.4 (initial)
Date: Tue, 10 Nov 2015 08:37:04 +0000
Message-ID: <10937.patch.e8e5fe9c32b7@nixpkgs.nixlore.dev>
In-Reply-To: <10937@nixpkgs.nixlore.dev>
References: <10937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10937/commits/e8e5fe9c32b74cd4548421a4232dcfdab2ea99cf
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 47 ++++++++++++++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00868989dab7..25b48b73bf33 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1620,6 +1620,36 @@ let
     };
   };
 
+  boto3 = buildPythonPackage rec {
+    name = "boto3-${version}";
+    version = "1.1.4";
+
+    src = pkgs.fetchurl {
+      url = "https://github.com/boto/boto3/archive/${version}.zip";
+      sha256 = "11fdfbq8ann11wdzmbd0djnb1biyyhs1jcc8maxmkcj2q9fw6dk0";
+    };
+
+    propagatedBuildInputs = [ self.botocore
+                              self.futures_2_2
+                              self.jmespath
+                            ];
+    buildInputs = [ self.docutils ];
+
+    meta = {
+      homepage = https://github.com/boto3/boto;
+
+      license = stdenv.lib.licenses.asl20;
+
+      description = "AWS SDK for Python";
+
+      longDescription = ''
+        Boto3 is the Amazon Web Services (AWS) Software Development Kit (SDK) for
+        Python, which allows Python developers to write software that makes use of
+        services like Amazon S3 and Amazon EC2.
+      '';
+    };
+  };
+
   botocore = buildPythonPackage rec {
     version = "1.2.0";
     name = "botocore-${version}";
@@ -7191,6 +7221,23 @@ let
     };
   };
 
+  futures_2_2 = buildPythonPackage rec {
+    version = "2.2.0";
+    name = "futures-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/f/futures/${name}.tar.gz";
+      sha256 = "1lqfzl3z3pkxakgbcrfy6x7x0fp3q18mj5lpz103ljj7fdqha70m";
+    };
+
+    meta = with stdenv.lib; {
+      description = "Backport of the concurrent.futures package from Python 3.2";
+      homepage = "https://github.com/agronholm/pythonfutures";
+      license = licenses.bsd2;
+      maintainers = with maintainers; [ garbas ];
+    };
+  };
+
   gcovr = buildPythonPackage rec {
     name = "gcovr-2.4";
 
