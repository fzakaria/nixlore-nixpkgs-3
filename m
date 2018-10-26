From: "qolii" <qoli@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hostapd: add explicit bridge config option, and assocated systemd-service dependency.
Date: Fri, 26 Oct 2018 17:29:03 +0000
Message-ID: <49171.patch.7b9fb4663137@nixpkgs.nixlore.dev>
In-Reply-To: <49171@nixpkgs.nixlore.dev>
References: <49171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49171/commits/7b9fb4663137443fc0bd3d6a6a8d0cd972535d41
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/hostapd.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/hostapd.nix b/nixos/modules/services/networking/hostapd.nix
index 553ae6a94aad..3061a9806f0e 100644
--- a/nixos/modules/services/networking/hostapd.nix
+++ b/nixos/modules/services/networking/hostapd.nix
@@ -20,6 +20,8 @@ let
     hw_mode=${AP.hwMode}
     channel=${toString AP.channel}
 
+    ${optionalString (AP.bridge != null) "bridge=${AP.bridge}"}
+
     # logging (debug level)
     logger_syslog=-1
     logger_syslog_level=2
@@ -40,7 +42,7 @@ let
   '' ;
 
   generateUnit = AP: let
-    escapedInterfaceName = utils.escapeSystemdPath AP.interface;
+    escapedInterfaceName = utils.escapeSystemdPath (if AP.bridge != null then AP.bridge else AP.interface);
   in nameValuePair "hostapd-${escapedInterfaceName}" {
     description = "hostapd wireless AP on ${AP.interface}";
 
