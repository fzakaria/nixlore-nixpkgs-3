From: "Tom Hunger" <tehunger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flake8: fix testing.
Date: Fri, 08 Sep 2017 22:05:50 +0000
Message-ID: <29136.patch.993e4d54e923@nixpkgs.nixlore.dev>
In-Reply-To: <29136@nixpkgs.nixlore.dev>
References: <29136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29136/commits/993e4d54e923a01ada654b150df8e5d16c936ffb
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/flake8/default.nix b/pkgs/development/python-modules/flake8/default.nix
index f7f78e709f92..dee7bf0077e2 100644
--- a/pkgs/development/python-modules/flake8/default.nix
+++ b/pkgs/development/python-modules/flake8/default.nix
@@ -13,6 +13,10 @@ buildPythonPackage rec {
     sha256 = "c20044779ff848f67f89c56a0e4624c04298cd476e25253ac0c36f910a1a11d8";
   };
 
+  checkPhase = ''
+    py.test
+  '';
+
   buildInputs = [ pytest mock pytestrunner ];
   propagatedBuildInputs = [ pyflakes pycodestyle mccabe ]
     ++ stdenv.lib.optionals (pythonOlder "3.4") [ enum34 ]
