From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nibabel: remove unneeded Python2 deps since support has been dropped
Date: Fri, 10 Jan 2020 21:37:55 +0000
Message-ID: <77472.patch.04f21ad21d19@nixpkgs.nixlore.dev>
In-Reply-To: <77472@nixpkgs.nixlore.dev>
References: <77472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77472/commits/04f21ad21d19fc7961c33f9884e1bbca70d6b970
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nibabel/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
index d4da8d1f9853..f39d84ecce96 100644
--- a/pkgs/development/python-modules/nibabel/default.nix
+++ b/pkgs/development/python-modules/nibabel/default.nix
@@ -2,9 +2,7 @@
 , lib
 , buildPythonPackage
 , fetchPypi
-, isPy3k
 , isPy27
-, bz2file
 , mock
 , nose
 , numpy
@@ -25,7 +23,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     numpy
     six
-  ] ++ lib.optional (!isPy3k) bz2file;
+  ];
 
   checkInputs = [ nose mock pytest ];
 
