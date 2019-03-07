From: =?utf-8?q?Robert_Sch=C3=BCtz?= <rschuetz17@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Remove explicit dep on setuptools
Date: Thu, 07 Mar 2019 14:25:02 +0000
Message-ID: <57025.patch.8260a1d53600@nixpkgs.nixlore.dev>
In-Reply-To: <57025@nixpkgs.nixlore.dev>
References: <57025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57025/commits/8260a1d53600d335658cd4a22acc7d06e505fadc
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per PR review.

Co-Authored-By: chreekat <b@chreekat.net>
---
 pkgs/development/python-modules/pyhocon/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyhocon/default.nix b/pkgs/development/python-modules/pyhocon/default.nix
index 7dbfd86d449b..b8af12d1a63c 100644
--- a/pkgs/development/python-modules/pyhocon/default.nix
+++ b/pkgs/development/python-modules/pyhocon/default.nix
@@ -4,7 +4,6 @@
 # Runtime inputs:
 , pyparsing
 # Check inputs:
-, setuptools
 , pytest
 , mock
 }:
@@ -20,7 +19,7 @@ buildPythonPackage rec{
 
   propagatedBuildInputs = [ pyparsing ];
 
-  checkInputs = [ setuptools pytest mock ];
+  checkInputs = [ pytest mock ];
 
   # Tests fail because necessary data files aren't packaged for PyPi yet.
   # See https://github.com/chimpler/pyhocon/pull/203
