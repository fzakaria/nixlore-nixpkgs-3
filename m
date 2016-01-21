From: "Nicolas Pouillard" <nicolas.pouillard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] pythonPackages.keepkey: init at 0.7.0
Date: Thu, 21 Jan 2016 23:01:29 +0000
Message-ID: <12530.patch.aa1094481310@nixpkgs.nixlore.dev>
In-Reply-To: <12530@nixpkgs.nixlore.dev>
References: <12530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12530/commits/aa1094481310bfbb4cf698692c95bf36d4c30b2d
X-GitHub-Login: np
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 954753e874bc..9741b7813a57 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -25010,6 +25010,30 @@ in modules // {
     };
   };
 
+  keepkey = buildPythonPackage rec{
+    version = "0.7.0";
+    name = "keepkey-${version}";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/k/keepkey/${name}.tar.gz";
+      sha256 = "1ikyp4jpydskznsrlwmxh9sn7b64aldwj2lf0phmb19r5kk06qmp";
+    };
+
+    propagatedBuildInputs = with self; [ protobuf2_6 hidapi ];
+
+    buildInputs = with self; [ ecdsa mnemonic ];
+
+    # There are no actual tests: "ImportError: No module named tests"
+    doCheck = false;
+
+    meta = {
+      description = "KeepKey Python client";
+      homepage = https://github.com/keepkey/python-keepkey;
+      license = licenses.gpl3;
+      maintainer = with maintainers; [ np ];
+    };
+  };
+
   ed25519 = buildPythonPackage rec {
     name = "ed25519-${version}";
     version = "1.4";
