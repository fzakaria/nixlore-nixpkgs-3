From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] asciidoctor: fix update.sh
Date: Thu, 04 Jul 2019 12:21:41 +0000
Message-ID: <64298.patch.f726160556e7@nixpkgs.nixlore.dev>
In-Reply-To: <64298@nixpkgs.nixlore.dev>
References: <64298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64298/commits/f726160556e74c8203f3f8dff0aa0dec07c0218c
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/typesetting/asciidoctor/default.nix | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/typesetting/asciidoctor/default.nix b/pkgs/tools/typesetting/asciidoctor/default.nix
index 16ab64db257f..2f1c7e461545 100644
--- a/pkgs/tools/typesetting/asciidoctor/default.nix
+++ b/pkgs/tools/typesetting/asciidoctor/default.nix
@@ -1,11 +1,12 @@
-{ lib, bundlerApp, makeWrapper, 
+{ lib, bundlerApp, makeWrapper,
   # Optional dependencies, can be null
-  epubcheck, kindlegen, 
+  epubcheck, kindlegen,
   # For the update shell
-  mkShell, bundix 
+  mkShell, bundix
 }:
 
-let app = bundlerApp {
+let
+  app = bundlerApp {
     pname = "asciidoctor";
     gemdir = ./.;
 
@@ -24,6 +25,10 @@ let app = bundlerApp {
           ${lib.optionalString (kindlegen != null) "--set KINDLEGEN ${kindlegen}/bin/kindlegen"}
       '';
 
+    passthru = {
+      inherit updateShell;
+    };
+
     meta = with lib; {
       description = "A faster Asciidoc processor written in Ruby";
       homepage = https://asciidoctor.org/;
@@ -33,9 +38,9 @@ let app = bundlerApp {
     };
   };
 
-  # Can't be defined directly in the passthru, since app.gems isn't defined at that point.
-  shell = mkShell { 
-    inputsFrom = lib.mapAttrs app.gems;
-    buildInputs = [ bundix ]; 
+  updateShell = mkShell {
+    inputsFrom = lib.attrValues app.gems;
+    buildInputs = [ bundix ];
   };
-in app.overrideAttrs (attrs: { passthru = attrs.passthru // { updateShell = shell; }; })
+in
+  app
