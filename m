From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-packages multiprocessing: remove package
Date: Tue, 15 Sep 2015 11:28:11 +0000
Message-ID: <9873.patch.3633a3b6f192@nixpkgs.nixlore.dev>
In-Reply-To: <9873@nixpkgs.nixlore.dev>
References: <9873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9873/commits/3633a3b6f192683e69fac617d54a9d80a9ca2f00
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

multiprocessing is a backport for Python 2.4 and 2.5. Both versions are
not supported on Nix. This removes the multiprocessing package.
---
 pkgs/top-level/python-packages.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a3458d522e42..07f391cdd554 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8505,15 +8505,6 @@ let
     };
   };
 
-  multiprocessing = buildPythonPackage rec {
-    name = "multiprocessing-2.6.2.1";
-
-    src = pkgs.fetchurl {
-      url = "https://pypi.python.org/packages/source/m/multiprocessing/${name}.tar.gz";
-      md5 = "5cc484396c040102116ccc2355379c72";
-    };
-  };
-
   munkres = buildPythonPackage rec {
     name = "munkres-1.0.6";
 
