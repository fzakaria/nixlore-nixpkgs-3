From: "rnhmjoj" <micheleguerinirocco@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pythonPackages.ledgerblue: init at 0.1.13
Date: Tue, 30 May 2017 18:10:25 +0000
Message-ID: <26251.patch.3f9b6ddbf523@nixpkgs.nixlore.dev>
In-Reply-To: <26251@nixpkgs.nixlore.dev>
References: <26251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26251/commits/3f9b6ddbf52386259b09d1697c1637b635463e96
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8fbabd6e5b25..0e0394d2efc9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -29765,6 +29765,27 @@ EOF
     };
   };
 
+  ledgerblue = buildPythonPackage rec {
+    name = "ledgerblue-${version}";
+    version = "0.1.13";
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/l/ledgerblue/${name}.tar.gz";
+      sha256 = "09bsiylvgax6m47w8r0myaf61xj9j0h1spvadx6fx31qy0iqicw0";
+    };
+
+    buildInputs = with self; [
+      hidapi pycrypto pillow protobuf future ecpy
+    ];
+
+    meta = {
+      description = "Python library to communicate with Ledger Blue/Nano S";
+      homepage = "https://github.com/LedgerHQ/blue-loader-python";
+      license = licenses.apache2;
+      maintainers = with maintainers; [ np ];
+    };
+  };
+
   ecpy = buildPythonPackage rec {
     name = "ECPy-${version}";
     version = "0.8.1";
