From: =?utf-8?q?Val=C3=A9rian_Galliat?= <val@codejam.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add io.js
Date: Sun, 08 Feb 2015 17:45:40 +0000
Message-ID: <6234.patch.c56256709bcb@nixpkgs.nixlore.dev>
In-Reply-To: <6234@nixpkgs.nixlore.dev>
References: <6234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6234/commits/c56256709bcba7182b0820fe697abf0fc703d64c
X-GitHub-Login: valeriangalliat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/iojs/default.nix         | 31 +++++++++++++++++++
 .../web/nodejs/build-node-package.nix         |  2 +-
 pkgs/top-level/all-packages.nix               |  7 +++++
 3 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/web/iojs/default.nix

diff --git a/pkgs/development/web/iojs/default.nix b/pkgs/development/web/iojs/default.nix
new file mode 100644
index 000000000000..bb596b3060fb
--- /dev/null
+++ b/pkgs/development/web/iojs/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, python, utillinux, nightly ? false }:
+
+let
+  version = if nightly then "1.1.1-nightly201502072c3121c606" else "1.1.0";
+  inherit (stdenv.lib) optional maintainers licenses platforms;
+in stdenv.mkDerivation {
+  name = "iojs-${version}";
+
+  src = fetchurl {
+    url = if nightly
+          then "https://iojs.org/download/nightly/v${version}/iojs-v${version}.tar.gz"
+          else "https://iojs.org/dist/v${version}/iojs-v${version}.tar.gz";
+    sha256 = if nightly
+             then "1jjh5f8kpcgdjjib9q1f2hqvrs6p4m4fyfbfy6dsdbzl2hglajvw"
+             else "0yvz3rw7d73snc1g447l4amqbbyydbyzr9ynykmyld7l3gdsif7h";
+  };
+
+  prePatch = ''
+    sed -e 's|^#!/usr/bin/env python$|#!${python}/bin/python|g' -i configure
+  '';
+
+  buildInputs = [ python ] ++ (optional stdenv.isLinux utillinux);
+  setupHook = ../nodejs/setup-hook.sh;
+
+  meta = {
+    description = "A friendly fork of Node.js with an open governance model";
+    homepage = https://iojs.org/;
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/web/nodejs/build-node-package.nix b/pkgs/development/web/nodejs/build-node-package.nix
index 1965521ba818..4b9e057243c0 100644
--- a/pkgs/development/web/nodejs/build-node-package.nix
+++ b/pkgs/development/web/nodejs/build-node-package.nix
@@ -38,7 +38,7 @@ let
 
   sources = runCommand "node-sources" {} ''
     tar --no-same-owner --no-same-permissions -xf ${nodejs.src}
-    mv *node* $out
+    mv $(find . -type d -mindepth 1 -maxdepth 1) $out
   '';
 
   # Convert deps to attribute set
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 766d2a3a3cc6..40fc5a102998 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1729,6 +1729,13 @@ let
     callPackage ./node-packages.nix { self = nodePackages; }
   );
 
+  iojs = callPackage ../development/web/iojs { };
+  iojs-nightly = callPackage ../development/web/iojs { nightly = true; };
+
+  iojsPackages = recurseIntoAttrs (
+    callPackage ./node-packages.nix { self = iojsPackages; nodejs = iojs; }
+  );
+
   ldapvi = callPackage ../tools/misc/ldapvi { };
 
   ldns = callPackage ../development/libraries/ldns { };
