From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs.lib -> lib
Date: Sat, 10 Aug 2019 12:25:51 +0000
Message-ID: <66436.patch.dcd50c0ea03f@nixpkgs.nixlore.dev>
In-Reply-To: <66436@nixpkgs.nixlore.dev>
References: <66436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66436/commits/dcd50c0ea03f3a5b028038e06b6b2e1ce7423404
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-options-doc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index df21d15e6eb6..88e052106a28 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -100,7 +100,7 @@ let
     === details
 
     Type:: ${value.type}
-    ${ if pkgs.lib.hasAttr "default" value
+    ${ if lib.hasAttr "default" value
        then ''
         Default::
         +
@@ -114,7 +114,7 @@ let
        then "Read Only:: {blank}"
       else ""
     }
-    ${ if pkgs.lib.hasAttr "example" value
+    ${ if lib.hasAttr "example" value
        then ''
         Example::
         +
@@ -129,7 +129,7 @@ let
 in rec {
   inherit optionsNix;
 
-  optionsAsciiDoc = pkgs.lib.concatStringsSep "\n" (pkgs.lib.mapAttrsToList singleAsciiDoc optionsNix);
+  optionsAsciiDoc = lib.concatStringsSep "\n" (lib.mapAttrsToList singleAsciiDoc optionsNix);
 
   optionsJSON = pkgs.runCommand "options.json"
     { meta.description = "List of NixOS options in JSON format";
