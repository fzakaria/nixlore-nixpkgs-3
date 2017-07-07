From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] only add existing directories to PATH
Date: Fri, 07 Jul 2017 15:53:20 +0000
Message-ID: <27216.patch.efdbd4e4d9ad@nixpkgs.nixlore.dev>
In-Reply-To: <27216@nixpkgs.nixlore.dev>
References: <27216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27216/commits/efdbd4e4d9ad29494f7077a0e31cc89709fec9e7
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 65f2e5d7af99..48b9bf173291 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -22,8 +22,20 @@ let
       allVariables =
         zipAttrsWith (n: concatLists) [ absoluteVariables suffixedVariables ];
 
+      filterPath = path: ''
+        # add existing directories to PATH
+        for i in "$HOME/bin" ${concatStringsSep " " path}; do
+          if [ -d "$i" ]; then
+            export PATH="$PATH:$i"
+          fi
+        done
+      '';
+
       exportVariables =
-        mapAttrsToList (n: v: ''export ${n}="${concatStringsSep ":" v}"'') allVariables;
+        mapAttrsToList (n: v:
+          if n == "PATH"
+          then filterPath v
+          else ''export ${n}="${concatStringsSep ":" v}"'') allVariables;
     in
       concatStringsSep "\n" exportVariables;
 in
@@ -167,9 +179,6 @@ in
          ${exportedEnvVars}
 
          ${cfg.extraInit}
-
-         # ~/bin if it exists overrides other bin directories.
-         export PATH="$HOME/bin:$PATH"
        '';
 
     system.activationScripts.binsh = stringAfter [ "stdio" ]
