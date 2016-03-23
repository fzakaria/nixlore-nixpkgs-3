From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups: refer systemd service to correct outputs
Date: Wed, 23 Mar 2016 11:27:58 +0000
Message-ID: <14150.patch.3e38a712dae3@nixpkgs.nixlore.dev>
In-Reply-To: <14150@nixpkgs.nixlore.dev>
References: <14150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14150/commits/3e38a712dae34d53c823556bd26e8d2d896b1ff6
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/printing/cupsd.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
index 59416560655d..1073207286c6 100644
--- a/nixos/modules/services/printing/cupsd.nix
+++ b/nixos/modules/services/printing/cupsd.nix
@@ -34,9 +34,10 @@ let
   bindir = pkgs.buildEnv {
     name = "cups-progs";
     paths =
-      [ cups additionalBackends cups_filters pkgs.ghostscript ]
-      ++ optional cfg.gutenprint gutenprint
-      ++ cfg.drivers;
+      map (drv: drv.bin or drv.out or drv)
+        ([ cups additionalBackends cups_filters pkgs.ghostscript ]
+         ++ optional cfg.gutenprint gutenprint
+         ++ cfg.drivers);
     pathsToLink = [ "/lib/cups" "/share/cups" "/bin" ];
     postBuild = cfg.bindirCmds;
     ignoreCollisions = true;
@@ -269,21 +270,21 @@ in
     environment.systemPackages = [ cups ] ++ optional polkitEnabled cups-pk-helper;
     environment.etc."cups".source = "/var/lib/cups";
 
-    services.dbus.packages = [ cups ] ++ optional polkitEnabled cups-pk-helper;
+    services.dbus.packages = [ cups.out ] ++ optional polkitEnabled cups-pk-helper;
 
     # Cups uses libusb to talk to printers, and does not use the
     # linux kernel driver. If the driver is not in a black list, it
     # gets loaded, and then cups cannot access the printers.
     boot.blacklistedKernelModules = [ "usblp" ];
 
-    systemd.packages = [ cups ];
+    systemd.packages = [ cups.out ];
 
     systemd.services.cups =
       { wantedBy = [ "multi-user.target" ];
         wants = [ "network.target" ];
         after = [ "network.target" ];
 
-        path = [ cups ];
+        path = [ cups.out ];
 
         preStart =
           ''
@@ -324,7 +325,7 @@ in
         partOf = [ "cups.service" "avahi-daemon.service" ];
         after = [ "cups.service" "avahi-daemon.service" ];
 
-        path = [ cups ];
+        path = [ cups.out ];
 
         serviceConfig.ExecStart = "${cups_filters}/bin/cups-browsed";
 
