From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] nixos/network-interfaces-scripted: Fix network-setup triggering
Date: Wed, 19 Nov 2014 03:08:31 +0000
Message-ID: <5043.patch.295a17f87249@nixpkgs.nixlore.dev>
In-Reply-To: <5043@nixpkgs.nixlore.dev>
References: <5043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5043/commits/295a17f87249ffc042964aa40b217cf045f9830a
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/network-interfaces-scripted.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
index a39f1a09a344..64291a62421d 100644
--- a/nixos/modules/tasks/network-interfaces-scripted.nix
+++ b/nixos/modules/tasks/network-interfaces-scripted.nix
@@ -123,6 +123,7 @@ in
                   # Only do an add if it's necessary.  This is
                   # useful when the Nix store is accessed via this
                   # interface (e.g. in a QEMU VM test).
+                  restart_network_interfaces=false
                 ''
               + flip concatMapStrings (ips) (ip:
                 let
@@ -142,7 +143,7 @@ in
                 '')
               + optionalString (ips != [ ])
                 ''
-                  if [ restart_network_setup = true ]; then
+                  if [ "$restart_network_setup" = "true" ]; then
                     # Ensure that the default gateway remains set.
                     # (Flushing this interface may have removed it.)
                     ${config.systemd.package}/bin/systemctl try-restart --no-block network-setup.service
