From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] python2Packages.jedi: fix tests
Date: Thu, 07 Sep 2017 10:31:47 +0000
Message-ID: <29074.patch.9c3a13666768@nixpkgs.nixlore.dev>
In-Reply-To: <29074@nixpkgs.nixlore.dev>
References: <29074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29074/commits/9c3a1366676875ce636895e99449a797adfa9dad
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e4bc14f6b79b398b4bd6c588f83a658be8326a7a)
---
 pkgs/development/python-modules/jedi/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index 3f5d48975374..1199435c7d22 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , pytest
+, glibcLocales
 }:
 
 buildPythonPackage rec {
@@ -14,10 +15,10 @@ buildPythonPackage rec {
     sha256 = "7abb618cac6470ebbd142e59c23daec5e6e063bfcecc8a43a037d2ab57276f4e";
   };
 
-  checkInputs = [ pytest ];
+  checkInputs = [ pytest glibcLocales ];
 
   checkPhase = ''
-    py.test test
+    LC_ALL="en_US.UTF-8" py.test test
   '';
 
   # 7 failed
