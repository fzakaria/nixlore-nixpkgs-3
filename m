From: "Tom Smeets" <Tom.TSmeets@Gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fractalart.service: autodetect screen size
Date: Mon, 27 Feb 2017 06:50:09 +0000
Message-ID: <23231.patch.a2004b66752d@nixpkgs.nixlore.dev>
In-Reply-To: <23231@nixpkgs.nixlore.dev>
References: <23231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23231/commits/a2004b66752d8e27e4428e46010b77c3d5b13ddb
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/fractalart.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/x11/fractalart.nix b/nixos/modules/services/x11/fractalart.nix
index af8b8f2707db..448248a58794 100644
--- a/nixos/modules/services/x11/fractalart.nix
+++ b/nixos/modules/services/x11/fractalart.nix
@@ -12,26 +12,25 @@ in {
     };
 
     width = mkOption {
-      type = types.int;
-      default = 1920;
+      type = types.nullOr types.int;
+      default = null;
+      example = 1920;
       description = "Screen width";
     };
 
     height = mkOption {
-      type = types.int;
-      default = 1080;
+      type = types.nullOr types.int;
+      default = null;
+      example = 1080;
       description = "Screen height";
     };
   };
+
   config = mkIf cfg.enable {
     environment.systemPackages = [ pkgs.haskellPackages.FractalArt ];
-    systemd.user.services.fractalart = {
-      before = [ "display-manager.service" ];
-      wantedBy = [ "default.target" ];
-      serviceConfig = {
-        Type = "oneshot";
-        ExecStart = "${pkgs.haskellPackages.FractalArt}/bin/FractalArt --no-bg -w ${toString cfg.width} -h ${toString cfg.height} -f .background-image";
-      };
-    };
+    services.xserver.displayManager.sessionCommands =
+      "${pkgs.haskellPackages.FractalArt}/bin/FractalArt --no-bg -f .background-image"
+        + optionalString (cfg.width  != null) " -w ${toString cfg.width}"
+        + optionalString (cfg.height != null) " -h ${toString cfg.height}";
   };
 }
