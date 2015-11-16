From: "Russell O'Connor" <oconnorr@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] replace-dependency.nix: new feature
Date: Mon, 16 Nov 2015 01:04:11 +0000
Message-ID: <11041.patch.782cfe94b099@nixpkgs.nixlore.dev>
In-Reply-To: <11041@nixpkgs.nixlore.dev>
References: <11041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11041/commits/782cfe94b09914fbd2f62a26f19db3ebdc6701ca
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When replace-dependency is given a drv that doesn't actually depend on oldDependency, then just return back the original drv but also issue a warning.
---
 pkgs/build-support/replace-dependency.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/replace-dependency.nix b/pkgs/build-support/replace-dependency.nix
index ed65b9dad1db..4138397f795f 100644
--- a/pkgs/build-support/replace-dependency.nix
+++ b/pkgs/build-support/replace-dependency.nix
@@ -17,11 +17,12 @@
 # };
 # This will rebuild glibc with your security patch, then copy over firefox
 # (and all of its dependencies) without rebuilding further.
-{ drv, oldDependency, newDependency }:
+{ drv, oldDependency, newDependency, verbose ? true }:
 
 with lib;
 
 let
+  warn = if verbose then builtins.trace else (x:y:y);
   references = import (runCommand "references.nix" { exportReferencesGraph = [ "graph" drv ]; } ''
     (echo {
     while read path
@@ -78,4 +79,6 @@ let
     (filter dependsOnOld (builtins.attrNames references))) // rewrittenDeps;
 
 in assert (stringLength (drvName (toString oldDependency)) == stringLength (drvName (toString newDependency)));
-getAttr (discard (toString drv)) rewriteMemo
+if hasAttr (discard (toString drv)) rewriteMemo
+then getAttr (discard (toString drv)) rewriteMemo
+else warn "replace-dependency.nix: derivation ${discard (toString drv)} does not depend on ${discard (toString oldDependency)}\n" drv
