From: "Siddiq" <143737097+mohaids@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/usbguard: expand option descriptions
Date: Thu, 17 Dec 2026 18:14:15 +0000
Message-ID: <603873.patch.d421e8a759a5@nixpkgs.nixlore.dev>
In-Reply-To: <603873@nixpkgs.nixlore.dev>
References: <603873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603873/commits/d421e8a759a5bc5f46764a0a057c0de5442a203c
X-GitHub-Login: mohaids
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/usbguard.nix | 40 +++++++++++++++++++-
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
index d9b9541a1d91..1fb671a310d8 100644
--- a/nixos/modules/services/security/usbguard.nix
+++ b/nixos/modules/services/security/usbguard.nix
@@ -49,7 +49,21 @@ in
 
   options = {
     services.usbguard = {
-      enable = lib.mkEnableOption "USBGuard daemon";
+      enable = lib.mkEnableOption "USBGuard daemon" // {
+        description = ''
+          Whether to enable the USBGuard daemon.
+
+          By default, USBGuard blocks USB devices that do not match a policy
+          rule, including devices already connected when the daemon starts.
+          With an empty policy, this can block USB keyboards, mice, and
+          internally connected USB devices such as built-in webcams.
+          Built-in keyboards and touchpads connected over interfaces such as
+          PS/2 or I²C are unaffected.
+
+          Configure allow rules for the USB devices you need in
+          {option}`services.usbguard.rules` before enabling the service.
+        '';
+      };
 
       package = lib.mkPackageOption pkgs "usbguard" { };
 
@@ -173,6 +187,10 @@ in
         ];
         description = ''
           A list of usernames that the daemon will accept IPC connections from.
+
+          By default, only `root` is listed. Add a username to this list to allow
+          that user to run `usbguard allow-device` without `sudo`. To grant access
+          by group membership, use {option}`services.usbguard.IPCAllowedGroups`.
         '';
       };
 
@@ -183,6 +201,10 @@ in
         description = ''
           A list of groupnames that the daemon will accept IPC connections
           from.
+
+          This list is empty by default. Add a group to allow its members to run
+          `usbguard allow-device` without `sudo`. To grant access to an individual
+          user, use {option}`services.usbguard.IPCAllowedUsers`.
         '';
       };
 
@@ -194,7 +216,21 @@ in
         '';
       };
 
-      dbus.enable = lib.mkEnableOption "USBGuard dbus daemon";
+      dbus.enable = lib.mkEnableOption "USBGuard dbus daemon" // {
+        description = ''
+          Whether to enable USBGuard D-Bus daemon.
+
+          This exposes USBGuard on the system D-Bus so programs such as
+          desktop components can list USB devices and request changes to
+          their authorization. A Polkit rule authorizes these D-Bus actions
+          for callers in active local sessions who belong
+          to a group listed in {option}`services.usbguard.IPCAllowedGroups`.
+
+          Desktop integrations can also change the running USBGuard policy.
+          For example, GNOME Settings Daemon can append a temporary rule
+          that allows devices that match no earlier rule.
+        '';
+      };
     };
   };
 
