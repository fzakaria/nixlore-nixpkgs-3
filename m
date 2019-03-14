From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitea: Add support for the REQUIRE_SIGNIN_VIEW option
Date: Thu, 14 Mar 2019 22:19:19 +0000
Message-ID: <57671.patch.7b90564d2ab2@nixpkgs.nixlore.dev>
In-Reply-To: <57671@nixpkgs.nixlore.dev>
References: <57671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57671/commits/7b90564d2ab27b0b39eadee9d9edb683ebce153c
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitea.nix | 10 ++++++++++
 nixos/tests/gitea.nix                 |  2 ++
 2 files changed, 12 insertions(+)

diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
index be4d38719785..ee3352def800 100644
--- a/nixos/modules/services/misc/gitea.nix
+++ b/nixos/modules/services/misc/gitea.nix
@@ -48,6 +48,7 @@ let
 
     [service]
     DISABLE_REGISTRATION = ${boolToString cfg.disableRegistration}
+    REQUIRE_SIGNIN_VIEW = ${boolToString cfg.requireSigninView}
 
     ${cfg.extraConfig}
   '';
@@ -263,6 +264,15 @@ in
         '';
       };
 
+      requireSigninView = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Require signin to view any pages.
+          This along with <literal>disableRegistration = true</literal> is useful to create a private git server.
+        '';
+      };
+
       extraConfig = mkOption {
         type = types.str;
         default = "";
diff --git a/nixos/tests/gitea.nix b/nixos/tests/gitea.nix
index d43efc3687a7..c4ad0cf9bd2a 100644
--- a/nixos/tests/gitea.nix
+++ b/nixos/tests/gitea.nix
@@ -65,6 +65,7 @@ with pkgs.lib;
       { config, pkgs, ... }:
       { services.gitea.enable = true;
         services.gitea.disableRegistration = true;
+        services.gitea.requireSigninView = true;
       };
 
     testScript = ''
@@ -74,6 +75,7 @@ with pkgs.lib;
       $machine->waitForOpenPort('3000');
       $machine->succeed("curl --fail http://localhost:3000/");
       $machine->succeed("curl --fail http://localhost:3000/user/sign_up | grep 'Registration is disabled. Please contact your site administrator.'");
+      $machine->succeed("curl --fail http://localhost:3000/example | grep -F '<a href=\"/user/login\">Found</a>.'");
     '';
   };
 }
