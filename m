From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pythonPackages.ecpy: init at 0.8.1
Date: Tue, 30 May 2017 18:10:24 +0000
Message-ID: <26251.patch.0db82856898d@nixpkgs.nixlore.dev>
In-Reply-To: <26251@nixpkgs.nixlore.dev>
References: <26251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26251/commits/0db82856898d3828a3eb0370dd4ba0428146828b
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 163c83dfa7a2..8fbabd6e5b25 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -29765,6 +29765,26 @@ EOF
     };
   };
 
+  ecpy = buildPythonPackage rec {
+    name = "ECPy-${version}";
+    version = "0.8.1";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/e/ecpy/${name}.tar.gz";
+      sha256 = "0ab60sx4bbsmccwmdvz1023r0cbzi4phar4ipzn5npdj5gw1ny4l";
+    };
+
+    buildInputs = with self; [
+      hidapi pycrypto pillow protobuf future
+    ];
+
+    meta = {
+      description = "Pure Pyhton Elliptic Curve Library";
+      homepage = "https://github.com/ubinity/ECPy";
+      license = licenses.apache;
+    };
+  };
+
   x11_hash = buildPythonPackage rec{
     version = "1.4";
     name = "x11_hash-${version}";
