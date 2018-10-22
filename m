From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] networkd: define linkConfig.Unmanaged for unmanaged interfaces
Date: Mon, 22 Oct 2018 08:42:23 +0000
Message-ID: <48811.patch.66705c62cd8e@nixpkgs.nixlore.dev>
In-Reply-To: <48811@nixpkgs.nixlore.dev>
References: <48811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48811/commits/66705c62cd8e8f25c985fb253f54d78a37599681
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provides a solution for #18962.
---
 .../tasks/network-interfaces-systemd.nix      | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index 88a30519ffb4..c28c2467374f 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -72,16 +72,20 @@ in
           };
       in mkMerge [ {
         enable = true;
-        networks."99-main" = (genericNetwork mkDefault) // {
-          # We keep the "broken" behaviour of applying this to all interfaces.
-          # In general we want to get rid of this workaround but there hasn't
-          # been any work on that.
-          # See the following issues for details:
-          # - https://github.com/NixOS/nixpkgs/issues/18962
-          # - https://github.com/NixOS/nixpkgs/issues/61629
-          matchConfig = mkDefault { Name = "*"; };
-        } // optionalAttrs (cfg.networkdUnmanagedInterfaces != "") {
-          name = "!${cfg.networkdUnmanagedInterfaces}";
+        networks = {
+         "90-unmanaged" = optionalAttrs (cfg.networkdUnmanagedInterfaces != "") {
+            matchConfig.Name = "${cfg.networkdUnmanagedInterfaces}";
+            linkConfig.Unmanaged = true;
+          };
+          "99-main" = (genericNetwork mkDefault) // {
+            # We keep the "broken" behaviour of applying this to all interfaces.
+            # In general we want to get rid of this workaround by setting the interface in
+            # networkdUnmanagedInterfaces attribute.
+            # See the following issues for details:
+            # - https://github.com/NixOS/nixpkgs/issues/18962
+            # - https://github.com/NixOS/nixpkgs/issues/61629
+            matchConfig = mkDefault { Name = "*"; };
+          };
         };
       }
       (mkMerge (forEach interfaces (i: {
