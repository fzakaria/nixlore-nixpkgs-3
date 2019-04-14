From: "ivanbrennan" <ivan.brennan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/less: add configuration assertions
Date: Sun, 14 Apr 2019 20:19:49 +0000
Message-ID: <59517.patch.f599eb2e967a@nixpkgs.nixlore.dev>
In-Reply-To: <59517@nixpkgs.nixlore.dev>
References: <59517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59517/commits/f599eb2e967aa306c71a02999fae747a1f695724
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of silently overriding values the user has configured for
commands, clearDefaultCommands, lineEditingKeys, or envVariables,
prevent the system from building a conflicted configuration and tell the
user what's causing the conflict.
---
 nixos/modules/programs/less.nix | 35 +++++++++++++++++++++++++++++----
 1 file changed, 31 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
index 9fdf99e9c694..189850e0f684 100644
--- a/nixos/modules/programs/less.nix
+++ b/nixos/modules/programs/less.nix
@@ -43,10 +43,6 @@ in
         example = literalExample "$${pkgs.my-configs}/lesskey";
         description = ''
           Path to lesskey configuration file.
-
-          <option>configFile</option> takes precedence over <option>commands</option>,
-          <option>clearDefaultCommands</option>, <option>lineEditingKeys</option>, and
-          <option>envVariables</option>.
         '';
       };
 
@@ -108,6 +104,37 @@ in
 
   config = mkIf cfg.enable {
 
+    assertions = [
+      { assertion = cfg.configFile != null -> cfg.commands == {};
+        message = ''
+          config.programs.less.configFile is assigned and
+          config.programs.less.commands is not empty.
+          Only one of these options should be configured.
+        '';
+      }
+      { assertion = cfg.configFile != null -> !cfg.clearDefaultCommands;
+        message = ''
+          config.programs.less.configFile is assigned and
+          config.programs.less.clearDefaultCommands is true.
+          Only one of these options should be configured.
+        '';
+      }
+      { assertion = cfg.configFile != null -> cfg.lineEditingKeys == {};
+        message = ''
+          config.programs.less.configFile is assigned and
+          config.programs.less.lineEditingKeys is not empty.
+          Only one of these options should be configured.
+        '';
+      }
+      { assertion = cfg.configFile != null -> cfg.envVariables == {};
+        message = ''
+          config.programs.less.configFile is assigned and
+          config.programs.less.envVariables is not empty.
+          Only one of these options should be configured.
+        '';
+      }
+    ];
+
     environment.systemPackages = [ pkgs.less ];
 
     environment.variables = {
