From: "Samuel Rivas" <samuelrivas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] PythonPackages.GitPython: 0.3.2 -> 1.0.1
Date: Tue, 10 Nov 2015 22:33:30 +0000
Message-ID: <10949.patch.06b2d6949536@nixpkgs.nixlore.dev>
In-Reply-To: <10949@nixpkgs.nixlore.dev>
References: <10949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10949/commits/06b2d694953657d1d4956390d87a5fb45cd75720
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ec37088c2e17..fb7319ea9765 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4166,12 +4166,13 @@ let
   };
 
   GitPython = buildPythonPackage rec {
-    name = "GitPython-0.3.2";
+    version = "1.0.1";
+    name = "GitPython-${version}";
     meta.maintainers = with maintainers; [ mornfall ];
 
     src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/source/G/GitPython/GitPython-0.3.2.RC1.tar.gz";
-      sha256 = "1q4lc2ps12l517mmrxc8iq6gxyhj6d77bnk1p7mxf38d99l8crzx";
+      url = "https://pypi.python.org/packages/source/G/GitPython/GitPython-${version}.tar.gz";
+      sha256 = "0q7plxnbbkp5dd0k73736l7gf932a89yy920yrgl8amfpixw324w";
     };
 
     buildInputs = with self; [ nose ];
