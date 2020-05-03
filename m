From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.miniupnpc: inherit from miniupnpc_2
Date: Sun, 03 May 2020 23:02:36 +0000
Message-ID: <86683.patch.637df7cd2fda@nixpkgs.nixlore.dev>
In-Reply-To: <86683@nixpkgs.nixlore.dev>
References: <86683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86683/commits/637df7cd2fda4cbea1c19b0cce3f033f712548fd
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should hopefully fix the build on Darwin.
---
 .../python-modules/miniupnpc/default.nix           | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/miniupnpc/default.nix b/pkgs/development/python-modules/miniupnpc/default.nix
index b3c559c84622..6ac2cb4c07df 100644
--- a/pkgs/development/python-modules/miniupnpc/default.nix
+++ b/pkgs/development/python-modules/miniupnpc/default.nix
@@ -1,18 +1,14 @@
-{ stdenv, buildPythonPackage, fetchPypi }:
+{ lib, buildPythonPackage, miniupnpc_2 }:
 
 buildPythonPackage rec {
   pname = "miniupnpc";
-  version = "2.0.2";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "0ca94zz7sr2x57j218aypxqcwkr23n8js30f3yrvvqbg929nr93y";
-  };
+  inherit (miniupnpc_2) version src nativeBuildInputs patches doCheck;
 
-  meta = with stdenv.lib; {
+  meta = {
     description = "miniUPnP client";
     homepage = "http://miniupnp.free.fr/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ peterhoeg ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ peterhoeg ];
   };
 }
