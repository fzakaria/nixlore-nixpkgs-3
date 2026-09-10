From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gitwatch: escape shell args
Date: Thu, 10 Sep 2026 11:57:05 +0000
Message-ID: <561894.patch.55dc4cc5eaef@nixpkgs.nixlore.dev>
In-Reply-To: <561894@nixpkgs.nixlore.dev>
References: <561894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561894/commits/55dc4cc5eaef36f872ce48e162ec7d3abad81992
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/gitwatch.nix  | 28 +++++++++++++++----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/monitoring/gitwatch.nix b/nixos/modules/services/monitoring/gitwatch.nix
index 3cb493378ffe..5801dc638a84 100644
--- a/nixos/modules/services/monitoring/gitwatch.nix
+++ b/nixos/modules/services/monitoring/gitwatch.nix
@@ -6,11 +6,14 @@
 }:
 let
   inherit (lib)
+    escapeShellArg
+    escapeShellArgs
     maintainers
     mapAttrs'
     mkEnableOption
     mkOption
     nameValuePair
+    optionals
     optionalString
     types
     ;
@@ -18,7 +21,12 @@ let
     name: cfg:
     nameValuePair "gitwatch-${name}" (
       let
-        getvar = flag: var: optionalString (cfg."${var}" != null) "${flag} ${cfg."${var}"}";
+        getvar =
+          flag: var:
+          optionals (cfg."${var}" != null) [
+            flag
+            cfg."${var}"
+          ];
         branch = getvar "-b" "branch";
         remote = getvar "-r" "remote";
         message = getvar "-m" "message";
@@ -35,10 +43,20 @@ let
           openssh
         ];
         script = ''
-          if [ -n "${cfg.remote}" ] && ! [ -d "${cfg.path}" ]; then
-            git clone ${branch} "${cfg.remote}" "${cfg.path}"
-          fi
-          gitwatch ${remote} ${message} ${branch} ${cfg.path}
+          ${optionalString (cfg.remote != null) ''
+            if ! [ -d ${escapeShellArg cfg.path} ]; then
+              git clone ${
+                escapeShellArgs (
+                  branch
+                  ++ [
+                    cfg.remote
+                    cfg.path
+                  ]
+                )
+              }
+            fi
+          ''}
+          exec gitwatch ${escapeShellArgs (remote ++ message ++ branch ++ [ cfg.path ])}
         '';
         serviceConfig.User = cfg.user;
       }
