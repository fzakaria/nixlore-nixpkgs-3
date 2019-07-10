From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixos/activation: refactor to remove duplication
Date: Wed, 10 Jul 2019 17:48:29 +0000
Message-ID: <64594.patch.a3180b5fc34a@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594/commits/a3180b5fc34a68aac245533b2ab52549148c0634
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same code was used for the system activation script and the user
activation script; factor it out to a common function.
---
 .../system/activation/activation-script.nix   | 22 ++++++-------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/system/activation/activation-script.nix b/nixos/modules/system/activation/activation-script.nix
index 74c150a848d1..a75a3f205571 100644
--- a/nixos/modules/system/activation/activation-script.nix
+++ b/nixos/modules/system/activation/activation-script.nix
@@ -5,17 +5,19 @@ with lib;
 
 let
 
-  addAttributeName = mapAttrs (a: v: v // {
+  sortSnippets = set: let withHeadlines = mapAttrs (a: v:
+    let entry = if isString v then noDepEntry v else v;
+    in entry // {
     text = ''
       #### Activation script snippet ${a}:
       _localstatus=0
-      ${v.text}
+      ${entry.text}
 
       if (( _localstatus > 0 )); then
         printf "Activation script snippet '%s' failed (%s)\n" "${a}" "$_localstatus"
       fi
     '';
-  });
+  }) set; in textClosureMap id (withHeadlines) (attrNames withHeadlines);
 
   path = with pkgs; map getBin
     [ coreutils
@@ -82,12 +84,7 @@ in
             # Ensure a consistent umask.
             umask 0022
 
-            ${
-              let
-                set' = mapAttrs (n: v: if isString v then noDepEntry v else v) set;
-                withHeadlines = addAttributeName set';
-              in textClosureMap id (withHeadlines) (attrNames withHeadlines)
-            }
+            ${sortSnippets set}
 
             # Make this configuration the current configuration.
             # The readlink is there to ensure that when $systemConfig = /system
@@ -137,12 +134,7 @@ in
           _status=0
           trap "_status=1 _localstatus=\$?" ERR
 
-          ${
-            let
-              set' = mapAttrs (n: v: if isString v then noDepEntry v else v) set;
-              withHeadlines = addAttributeName set';
-            in textClosureMap id (withHeadlines) (attrNames withHeadlines)
-          }
+          ${sortSnippets set}
 
           exit $_status
         '';
