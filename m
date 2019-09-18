From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.kernel: adds loadConfig function
Date: Wed, 18 Sep 2019 08:45:04 +0000
Message-ID: <69013.patch.c26337a2d0cf@nixpkgs.nixlore.dev>
In-Reply-To: <69013@nixpkgs.nixlore.dev>
References: <69013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69013/commits/c26337a2d0cf121c17013aea15e59cca9bb74ef4
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lib.kernel.loadConfig loads a kernel's .config into an attribute set.
---
 lib/kernel.nix | 33 +++++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/lib/kernel.nix b/lib/kernel.nix
index 2ce19f8cb68c..590214a4f57e 100644
--- a/lib/kernel.nix
+++ b/lib/kernel.nix
@@ -4,6 +4,39 @@ with lib;
 {
 
 
+  /*
+    Converts the kernel final configuration file into a structured nix config
+    Example:
+      loadConfig linux.configfile.outPath
+    returns
+        { IDE = "y"; ... }
+   */
+  loadConfig = configFilename: let
+
+    lines = filter (x: builtins.typeOf x == "string")
+        (builtins.split "\n" (builtins.readFile configFilename));
+
+    parseLine = line:
+      let
+        # String options have double quotes, e.g. 'CONFIG_NLS_DEFAULT="utf8"' and allow escaping.
+        match_freeform = builtins.match ''^CONFIG_([A-Za-z0-9_]+)="(.*)"$'' line;
+        match_tristate = builtins.match ''^CONFIG_([A-Za-z0-9_]+)=(.*)$'' line;
+        match_unset = builtins.match ''^# CONFIG_([A-Za-z0-9_]+) is not set$'' line;
+        match = if (match_freeform != null && (length match_freeform == 2) ) then
+          { "${head match_freeform}" = last match_freeform; }
+        else if (match_tristate != null && (length match_tristate == 2)) then
+          { "${head match_tristate}" = last match_tristate; }
+        else if (match_unset != null) then
+          { "${head match_unset}" = "n"; }
+        else
+          {}
+        ;
+
+      in
+        match;
+    in
+      builtins.foldl' (prev: line: prev // (parseLine line) ) {} lines ;
+
   # Keeping these around in case we decide to change this horrible implementation :)
   option = x:
       x // { optional = true; };
