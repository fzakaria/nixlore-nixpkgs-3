From: "Alois Cochard" <alois.cochard@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python python-snappy: init at 0.5
Date: Wed, 18 Nov 2015 22:00:27 +0000
Message-ID: <11134.patch.d120e1572e62@nixpkgs.nixlore.dev>
In-Reply-To: <11134@nixpkgs.nixlore.dev>
References: <11134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11134/commits/d120e1572e62212d036dfdf580e0f4d6425ceb8e
X-GitHub-Login: aloiscochard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 22cdc99fcefc..61573fc137d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5442,6 +5442,27 @@ let
     propagatedBuildInputs = with self; [ pyramid hawkauthlib tokenlib webtest ];
   };
 
+  python-snappy = buildPythonPackage rec {
+    name = "python-snappy-${version}";
+    version = "0.5";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/p/python-snappy/${name}.tar.gz";
+      sha256 = "c7fe37679ebfc73840c7cc83657a76bc1ac978efa286b8ac3569fd0630d2b80d";
+    };
+
+    buildInputs = with self; [
+      pkgs.snappy
+      pytestcov
+    ];
+
+    meta = {
+      description = "Python library for the snappy compression library from Google";
+      homepage = "http://code.google.com/p/snappy";
+      license = licenses.bsd3;
+    };
+  };
+
   radicale = buildPythonPackage rec {
     name = "radicale-${version}";
     namePrefix = "";
