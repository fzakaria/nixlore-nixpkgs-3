From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Python: re-enable default testing
Date: Mon, 09 May 2016 16:39:23 +0000
Message-ID: <15326.patch.3beda443bc15@nixpkgs.nixlore.dev>
In-Reply-To: <15326@nixpkgs.nixlore.dev>
References: <15326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15326/commits/3beda443bc1571ef1d73afe0b3a5463f89299c53
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 303e976 default testing of setuptools packages was accidentally
disabled.
---
 pkgs/development/python-modules/generic/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index b8e1e8cad71b..a90b66a33757 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -93,11 +93,13 @@ let
           runHook postCheck
         '';
 
-        # We run all tests after software has been installed since that is
-        # a common idiom in Python
-        #
+        # Python packages that are installed with setuptools
+        # are typically distributed with tests.
+        # With Python it's a common idiom to run the tests
+        # after the software has been installed.
+
         # For backwards compatibility, let's use an alias
-        doInstallCheck = attrs.doCheck or false;
+        doInstallCheck = attrs.doCheck or true;
       }
     else
       throw "Unsupported format ${format}";
@@ -121,7 +123,7 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs ["disabled" "doCheck"] //
     runHook postConfigure
   '';
 
-  # Python packages don't have a checkPhase, only a installCheckPhase
+  # Python packages don't have a checkPhase, only an installCheckPhase
   doCheck = false;
 
   installPhase = attrs.installPhase or ''
