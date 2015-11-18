From: "Alois Cochard" <alois.cochard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python pykafka: init at 2.0.3
Date: Wed, 18 Nov 2015 22:00:28 +0000
Message-ID: <11134.patch.8adc5be5b4f5@nixpkgs.nixlore.dev>
In-Reply-To: <11134@nixpkgs.nixlore.dev>
References: <11134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11134/commits/8adc5be5b4f55ccdb2bdfd17e276db950ee070f9
X-GitHub-Login: aloiscochard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61573fc137d1..1fbc068be176 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5253,6 +5253,39 @@ let
     };
   };
 
+  pykafka = buildPythonPackage rec {
+    name = "pykafka-${version}";
+    version = "2.0.3";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/p/pykafka/${name}.tar.gz";
+      sha256 = "6c7b475d86a9c4867a88c1e5c3b0ea3af46b55b3ba2408378d161cb9b9ac73ea";
+    };
+
+    buildInputs = with self; [
+      mock
+      python-snappy
+      tabulate
+      unittest2
+      coverage
+      pytest
+      pytestcov
+    ];
+
+    propagatedBuildInputs = with self; [
+      kazoo
+    ];
+
+    meta = {
+      description = "Full-Featured Pure-Python Kafka Client";
+      homepage = "https://github.com/Parsely/pykafka";
+      license = licenses.asl20;
+    };
+
+    doCheck = false;
+  };
+
+
   pyramid = buildPythonPackage rec {
     name = "pyramid-1.5.7";
 
