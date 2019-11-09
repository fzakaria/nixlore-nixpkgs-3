From: "Danielle Lancashire" <dani@builds.terrible.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/calibre-server: Add address configuration
Date: Sat, 09 Nov 2019 12:53:47 +0000
Message-ID: <73110.patch.31cb85ae0720@nixpkgs.nixlore.dev>
In-Reply-To: <73110@nixpkgs.nixlore.dev>
References: <73110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73110/commits/31cb85ae0720af65d3459e1130d3926a9c544612
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit introduces two new fields into the configuration of
calibre-server, listenAddress and port. These allow the operator to
configure the addresses that calibre should listen on, and the port it
should bind to respectively.

The default values here are copied from calibre itself, to avoid
backwards compatibility issues or more complicated service
configuration.
---
 .../modules/services/misc/calibre-server.nix  | 28 +++++++++++++------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/misc/calibre-server.nix b/nixos/modules/services/misc/calibre-server.nix
index 84c04f403d3a..23668dac9e04 100644
--- a/nixos/modules/services/misc/calibre-server.nix
+++ b/nixos/modules/services/misc/calibre-server.nix
@@ -13,20 +13,34 @@ in
   ###### interface
 
   options = {
-
     services.calibre-server = {
-
       enable = mkEnableOption "calibre-server";
 
       libraryDir = mkOption {
         description = ''
           The directory where the Calibre library to serve is.
-          '';
-          type = types.path;
+        '';
+        type = types.path;
       };
 
-    };
+      listenAddress = mkOption {
+        default = "::";
+        example = "127.0.0.1";
+        description = ''
+          The interface on which to listen for connections. The value "::" will
+          listen on all available IPv4 and IPv6 addresses.
+        '';
+        type = types.str;
+      };
 
+      port = mkOption {
+        default = 8080;
+        description = ''
+          The port the Calibre server should listen on.
+        '';
+        type = types.int;
+      };
+    };
   };
 
 
@@ -42,9 +56,8 @@ in
         serviceConfig = {
           User = "calibre-server";
           Restart = "always";
-          ExecStart = "${pkgs.calibre}/bin/calibre-server ${cfg.libraryDir}";
+          ExecStart = "${pkgs.calibre}/bin/calibre-server --listen-on ${cfg.listenAddress} --port ${toString cfg.port} ${cfg.libraryDir}";
         };
-
       };
 
     environment.systemPackages = [ pkgs.calibre ];
@@ -59,5 +72,4 @@ in
       };
 
   };
-
 }
