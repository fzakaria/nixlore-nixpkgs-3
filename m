From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python numtraits: init at 0.2
Date: Mon, 09 Nov 2015 19:00:05 +0000
Message-ID: <10927.patch.8ea2c841196b@nixpkgs.nixlore.dev>
In-Reply-To: <10927@nixpkgs.nixlore.dev>
References: <10927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10927/commits/8ea2c841196b8e21812dd1645f3b5e5d52053d37
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f1090d4faa0a..d267621b0d82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10263,6 +10263,26 @@ let
     };
   };
 
+  numtraits = buildPythonPackage rec {
+    name = "numtraits-${version}";
+    version = "0.2";
+
+    src = pkgs.fetchurl {
+      url = "https://pypi.python.org/packages/source/n/numtraits/${name}.tar.gz";
+      sha256 = "2fca9a6c9334f7358ef1a3e2e64ccaa6a479fc99fc096910e0d5fbe8edcdfd7e";
+    };
+
+    buildInputs = with self; [ pytest ];
+    propagatedBuildInputs = with self; [ numpy traitlets];
+
+    meta = {
+      description = "Numerical traits for Python objects";
+      license = licenses.bsd2;
+      maintainer = with maintainers; [ fridh ];
+      homepage = https://github.com/astrofrog/numtraits;
+    };
+  };
+
   nwdiag = buildPythonPackage rec {
     name = "nwdiag-1.0.3";
 
