From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/resolved: Include dbus alias of resolved unit
Date: Fri, 08 May 2020 12:21:49 +0000
Message-ID: <87263.patch.7fe539f79900@nixpkgs.nixlore.dev>
In-Reply-To: <87263@nixpkgs.nixlore.dev>
References: <87263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87263/commits/7fe539f79900efb6b8b6265ade11fdab460ca1da
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will make dbus socket activation for it work

When `systemd-resolved` is restarted; this would lead to unavailability
of DNS lookups.  You're supposed to use DBUS socket activation to buffer
resolved requests; such that restarts happen without downtime
---
 nixos/modules/system/boot/resolved.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index b7aaef575ac1..7ad643130a85 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -144,6 +144,7 @@ in
 
     systemd.additionalUpstreamSystemUnits = [
       "systemd-resolved.service"
+      "dbus-org.freedesktop.resolve1.service"
     ];
 
     systemd.services.systemd-resolved = {
