From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Revert "geoclue2 service: add option to run demo agent"
Date: Tue, 15 Jan 2019 21:39:26 +0000
Message-ID: <54005.patch.e99d03715acb@nixpkgs.nixlore.dev>
In-Reply-To: <54005@nixpkgs.nixlore.dev>
References: <54005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54005/commits/e99d03715acb7752f793d93f3dacc0c7aea10486
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 316669327c6cb0e85dc522f0b7af55db33474553.
---
 nixos/modules/services/desktops/geoclue2.nix  | 39 ++++---------------
 .../services/x11/desktop-managers/gnome3.nix  |  2 -
 2 files changed, 7 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/services/desktops/geoclue2.nix b/nixos/modules/services/desktops/geoclue2.nix
index dafb0af20756..c5a000d5c6a7 100644
--- a/nixos/modules/services/desktops/geoclue2.nix
+++ b/nixos/modules/services/desktops/geoclue2.nix
@@ -4,10 +4,6 @@
 
 with lib;
 
-let
-  # the demo agent isn't built by default, but we need it here
-  package = pkgs.geoclue2.override { withDemoAgent = config.services.geoclue2.enableDemoAgent; };
-in
 {
 
   ###### interface
@@ -25,42 +21,21 @@ in
         '';
       };
 
-      enableDemoAgent = mkOption {
-        type = types.bool;
-        default = true;
-        description = ''
-          Whether to use the GeoClue demo agent. This should be
-          overridden by desktop environments that provide their own
-          agent.
-        '';
-      };
-
     };
 
   };
 
 
   ###### implementation
+
   config = mkIf config.services.geoclue2.enable {
 
-    environment.systemPackages = [ package ];
-
-    services.dbus.packages = [ package ];
-
-    systemd.packages = [ package ];
-  
-    # this needs to run as a user service, since it's associated with the
-    # user who is making the requests
-    systemd.user.services = mkIf config.services.geoclue2.enableDemoAgent { 
-      "geoclue-agent" = {
-        description = "Geoclue agent";
-        script = "${package}/libexec/geoclue-2.0/demos/agent";
-        # this should really be `partOf = [ "geoclue.service" ]`, but
-        # we can't be part of a system service, and the agent should
-        # be okay with the main service coming and going
-        wantedBy = [ "default.target" ];
-      };
-    };
+    environment.systemPackages = [ pkgs.geoclue2 ];
+
+    services.dbus.packages = [ pkgs.geoclue2 ];
+
+    systemd.packages = [ pkgs.geoclue2 ];
+
   };
 
 }
diff --git a/nixos/modules/services/x11/desktop-managers/gnome3.nix b/nixos/modules/services/x11/desktop-managers/gnome3.nix
index b2bfec6b50fc..3033e53e6f8d 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome3.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome3.nix
@@ -97,8 +97,6 @@ in {
     services.udisks2.enable = true;
     services.accounts-daemon.enable = true;
     services.geoclue2.enable = mkDefault true;
-    # GNOME should have its own geoclue agent
-    services.geoclue2.enableDemoAgent = false;
     services.dleyna-renderer.enable = mkDefault true;
     services.dleyna-server.enable = mkDefault true;
     services.gnome3.at-spi2-core.enable = true;
