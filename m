From: =?utf-8?q?Th=C3=A9ophane_Hufschmitt?= <theophane.hufschmitt@polytechnique.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pythonPackages.repeated_test : init at 0.1a3
Date: Wed, 20 Apr 2016 08:34:01 +0000
Message-ID: <14845.patch.130078a73abb@nixpkgs.nixlore.dev>
In-Reply-To: <14845@nixpkgs.nixlore.dev>
References: <14845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14845/commits/130078a73abb2bf334ba11027ac20c75d43f662e
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1232f7a58fd2..56a42db00caf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -26588,4 +26588,27 @@ in modules // {
       maintainers = with maintainers; [];
     };
   };
+
+  repeated_test = buildPythonPackage rec {
+    name = "repeated_test-${version}";
+    version = "0.1a3";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/r/repeated-test/${name}.tar.gz";
+      sha256 = "062syp7kl2g0x6qx3z8zb5sdycpi7qcpxp9iml2v8dqzqnij9bpg";
+    };
+
+    buildInputs = with self; [
+      unittest2
+    ];
+    propagatedBuildInputs = with self; [
+      six
+    ];
+
+    meta = {
+      description = "A quick unittest-compatible framework for repeating a test function over many fixtures";
+      homepage = "https://github.com/epsy/repeated_test";
+      license = licenses.mit;
+    };
+  };
 }
