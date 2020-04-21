From: "Kolby Dauler" <kolby.dauler@keeptruckin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trufflehog: 2.0.97 -> 2.1.11
Date: Tue, 21 Apr 2020 23:44:12 +0000
Message-ID: <85730.patch.9c17871402b8@nixpkgs.nixlore.dev>
In-Reply-To: <85730@nixpkgs.nixlore.dev>
References: <85730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85730/commits/9c17871402b8e4b242373c438c8504068f69d33f
X-GitHub-Login: kdauler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/trufflehog/default.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/security/trufflehog/default.nix b/pkgs/tools/security/trufflehog/default.nix
index a992d527c26c..353590ed87c8 100644
--- a/pkgs/tools/security/trufflehog/default.nix
+++ b/pkgs/tools/security/trufflehog/default.nix
@@ -3,25 +3,20 @@
 let
   truffleHogRegexes = python3Packages.buildPythonPackage rec {
     pname = "truffleHogRegexes";
-<<<<<<< HEAD
-    version = "0.0.4";
-    src = pythonPackages.fetchPypi {
-=======
     version = "0.0.7";
     src = python3Packages.fetchPypi {
->>>>>>> 2c28266fcef... trufflehog: 2.0.97 -> 2.1.11
       inherit pname version;
-      sha256 = "09vrscbb4h4w01gmamlzghxx6cvrqdscylrbdcnbjsd05xl7zh4z";
+      sha256 = "b81dfc60c86c1e353f436a0e201fd88edb72d5a574615a7858485c59edf32405";
     };
   };
 in
   python3Packages.buildPythonApplication rec {
     pname = "truffleHog";
-    version = "2.0.97";
+    version = "2.1.11";
 
     src = python3Packages.fetchPypi {
       inherit pname version;
-      sha256 = "034kpv1p4m90286slvc6d4mlrzaf0b5jbd4qaj87hj65wbpcpg8r";
+      sha256 = "53619f0c5be082abd377f987291ace80bc3b88f864972b1a30494780980f769e";
     };
 
     # Relax overly restricted version constraint
