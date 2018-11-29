From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lit: 0.6.0 -> 0.7.0
Date: Thu, 29 Nov 2018 14:46:44 +0000
Message-ID: <51231.patch.ef12b9cbd68a@nixpkgs.nixlore.dev>
In-Reply-To: <51231@nixpkgs.nixlore.dev>
References: <51231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51231/commits/ef12b9cbd68ac754e9445d84d6cee1f7df7935d1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(LLVM6 -> LLVM7)
---
 pkgs/development/tools/misc/lit/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/misc/lit/default.nix b/pkgs/development/tools/misc/lit/default.nix
index 60f256c2ddaf..ff3d989cd861 100644
--- a/pkgs/development/tools/misc/lit/default.nix
+++ b/pkgs/development/tools/misc/lit/default.nix
@@ -1,12 +1,12 @@
-{ lib, python2 }:
+{ lib, python }:
 
-python2.pkgs.buildPythonApplication rec {
+python.pkgs.buildPythonApplication rec {
   pname = "lit";
-  version = "0.6.0";
+  version = "0.7.0";
 
-  src = python2.pkgs.fetchPypi {
+  src = python.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "1png3jgbhrw8a602gy6rnzvjcrj8w2p2kk6szdg9lz42zr090lgb";
+    sha256 = "13b32f1f1b3912bbf2bda91e9d1609abc92c0b4ce83276fe13a340516252e4b0";
   };
 
   # Non-standard test suite. Needs custom checkPhase.
