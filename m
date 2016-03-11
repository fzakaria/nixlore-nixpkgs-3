From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/13] kafka: init at 0.9.5
Date: Fri, 11 Mar 2016 12:07:26 +0000
Message-ID: <13835.patch.e86d15145f80@nixpkgs.nixlore.dev>
In-Reply-To: <13835@nixpkgs.nixlore.dev>
References: <13835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13835/commits/e86d15145f8082bcd4b54caca0cee2f48544fa24
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 146406e610b5..c788f428d350 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10829,6 +10829,30 @@ in modules // {
     };
   };
 
+  kafka = buildPythonPackage rec {
+    name = "kafka-python-${version}";
+    version = "0.9.5";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/k/kafka-python/${name}.tar.gz";
+      sha256 = "0swisyk9sk20wr3mz8ap3wnxyrr46mqmb9c5gn7kp1zyfz3rmvhl";
+    };
+
+    propagatedBuildInputs = with self; [ six ];
+
+    # The error message is:
+    #     ERROR: toxini file 'tox.ini' not found
+    # and I don't understand why because there is a tox.ini
+    doCheck = false;
+
+    buildInputs = with self; [ tox mock ];
+
+    meta = {
+      description = "Client for the Apache Kafka distributed stream processing system";
+      homepage    = https://github.com/dpkp/kafka-python;
+      license     = licenses.asl20;
+    };
+  };
 
   keyring = buildPythonPackage rec {
     name = "keyring-8.4.1";
