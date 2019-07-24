From: "Tom Midson" <tom.midson@tiny.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildGoModule: Add bazaar support
Date: Wed, 24 Jul 2019 06:15:23 +0000
Message-ID: <65320.patch.609dac0ee370@nixpkgs.nixlore.dev>
In-Reply-To: <65320@nixpkgs.nixlore.dev>
References: <65320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65320/commits/609dac0ee370a30255730a84e0c77903330880b5
X-GitHub-Login: trcm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/go-modules/generic/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/go-modules/generic/default.nix b/pkgs/development/go-modules/generic/default.nix
index cd98aa1fa9a6..f9c9db8a4347 100644
--- a/pkgs/development/go-modules/generic/default.nix
+++ b/pkgs/development/go-modules/generic/default.nix
@@ -1,4 +1,4 @@
-{ go, cacert, git, lib, removeReferencesTo, stdenv }:
+{ go, cacert, git, lib, removeReferencesTo, stdenv, runCommandNoCC, makeWrapper, bazaar }:
 
 { name ? "${args'.pname}-${args'.version}"
 , src
@@ -33,10 +33,16 @@ let
 
   removeExpr = refs: ''remove-references-to ${lib.concatMapStrings (ref: " -t ${ref}") refs}'';
 
+  bazaarNoCertValidation =
+    runCommandNoCC "bzr-no-cert-validation" {
+      inherit bazaar;
+      buildInputs = [ makeWrapper ];
+    } "makeWrapper $bazaar/bin/bzr $out/bin/bzr --add-flags -Ossl.cert_reqs=none";
+
   go-modules = go.stdenv.mkDerivation {
     name = "${name}-go-modules";
 
-    nativeBuildInputs = [ go git cacert ];
+    nativeBuildInputs = [ go git cacert bazaarNoCertValidation ];
 
     inherit (args) src;
     inherit (go) GOOS GOARCH;
@@ -202,5 +208,5 @@ let
   });
 in if disabled then
   throw "${package.name} not supported for go ${go.meta.branch}"
-else
-  package
+   else
+     package
