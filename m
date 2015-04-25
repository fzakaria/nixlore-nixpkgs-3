From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: add gmpy
Date: Sat, 25 Apr 2015 13:16:05 +0000
Message-ID: <7554.patch.d9c5faea8800@nixpkgs.nixlore.dev>
In-Reply-To: <7554@nixpkgs.nixlore.dev>
References: <7554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7554/commits/d9c5faea880001af9423294b93949cfdd55b744f
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d3ba25347be..83f2719be751 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5323,6 +5323,24 @@ let
     };
   };
 
+  gmpy = buildPythonPackage rec {
+    name = "gmpy-1.17";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/g/gmpy/gmpy-1.17.zip";
+      md5 = "2bf419076b06e107167e219f60ac6d27";
+    };
+
+    buildInputs = [ pkgs.gmp ];
+
+    meta = with stdenv.lib; {
+      description = "General MultiPrecision arithmetic for Python";
+      license     = licenses.lgpl;
+      maintainers = with maintainers; [ offline ];
+      platforms   = platforms.unix;
+    };
+  };
+
   goobook = buildPythonPackage rec {
     name = "goobook-1.5";
     disabled = isPy3k;
