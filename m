From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gevent: no longer depends on importlib-metadata
Date: Wed, 30 Dec 2026 20:52:52 +0000
Message-ID: <609570.patch.12bc084f634e@nixpkgs.nixlore.dev>
In-Reply-To: <609570@nixpkgs.nixlore.dev>
References: <609570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609570/commits/12bc084f634e00a901153603259e67c521777e68
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gevent/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
index 44e671f5cd2a..bb7ed478c217 100644
--- a/pkgs/development/python-modules/gevent/default.nix
+++ b/pkgs/development/python-modules/gevent/default.nix
@@ -9,7 +9,6 @@
   cffi,
   cython,
   greenlet,
-  importlib-metadata,
   setuptools,
   zope-event,
   zope-interface,
@@ -45,7 +44,6 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    importlib-metadata
     zope-event
     zope-interface
   ]
@@ -53,9 +51,6 @@ buildPythonPackage rec {
 
   env = {
     GEVENTSETUP_EMBED = "0";
-  }
-  // lib.optionalAttrs stdenv.cc.isGNU {
-    NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
   };
 
   # Bunch of failures.
