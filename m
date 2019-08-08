From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fixup! installer: Don't run graphical installer ISOs as root
Date: Thu, 08 Aug 2019 04:25:07 +0000
Message-ID: <66313.patch.d181cc636da6@nixpkgs.nixlore.dev>
In-Reply-To: <66313@nixpkgs.nixlore.dev>
References: <66313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66313/commits/d181cc636da6fbd4490c7147224093e694585fa8
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Move the config to installation-device.nix
* correct mingetty helpline

polkit config is still in graphical-base because
that is where polkit is useful.
---
 .../cd-dvd/installation-cd-graphical-base.nix | 14 ----------
 .../modules/profiles/installation-device.nix  | 26 ++++++++++++++-----
 2 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index 675f4882285d..b6d62c6454d4 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -8,20 +8,6 @@ with lib;
 {
   imports = [ ./installation-cd-base.nix ];
 
-  users.extraUsers.live = {
-    isNormalUser = true;
-    uid = 1000;
-    extraGroups = [ "wheel" "networkmanager" "video" ];
-    # Allow the graphical user to login without password
-    initialHashedPassword = "";
-  };
-
-  # Allow passwordless sudo from live user
-  security.sudo = {
-    enable = lib.mkForce true;
-    wheelNeedsPassword = lib.mkForce false;
-  };
-
   # Whitelist wheel users to do anything
   # This is useful for things like pkexec
   security.polkit.extraConfig = ''
diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 580ea4a58e5b..e2ca60b735a9 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -32,17 +32,34 @@ with lib;
     #services.rogue.enable = true;
 
     # Disable some other stuff we don't need.
-    security.sudo.enable = mkDefault false;
     services.udisks2.enable = mkDefault false;
 
+    # Use less privileged live user
+    users.extraUsers.live = {
+      isNormalUser = true;
+      uid = 1000;
+      extraGroups = [ "wheel" "networkmanager" "video" ];
+      # Allow the graphical user to login without password
+      initialHashedPassword = "";
+    };
+
+    # Allow the user to log in as root without a password.
+    users.users.root.initialHashedPassword = "";
+
+    # Allow passwordless sudo from live user
+    security.sudo = {
+      enable = mkDefault true;
+      wheelNeedsPassword = mkForce false;
+    };
+
     # Automatically log in at the virtual consoles.
-    services.mingetty.autologinUser = "root";
+    services.mingetty.autologinUser = "live";
 
     # Some more help text.
     services.mingetty.helpLine =
       ''
 
-        The "root" account has an empty password.  ${
+        The "live" and "root" account have empty passwords.  ${
           optionalString config.services.xserver.enable
             "Type `systemctl start display-manager' to\nstart the graphical user interface."}
       '';
@@ -86,8 +103,5 @@ with lib;
     # because we have the firewall enabled. This makes installs from the
     # console less cumbersome if the machine has a public IP.
     networking.firewall.logRefusedConnections = mkDefault false;
-
-    # Allow the user to log in as root without a password.
-    users.users.root.initialHashedPassword = "";
   };
 }
