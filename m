From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wireguard-networkd: fix endpoint refresh with immutable /etc
Date: Mon, 28 Dec 2026 07:41:26 +0000
Message-ID: <608378.patch.f3586a59d436@nixpkgs.nixlore.dev>
In-Reply-To: <608378@nixpkgs.nixlore.dev>
References: <608378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608378/commits/f3586a59d436ef74d1af8cfd08309c134328720b
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/wireguard-networkd.nix       | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
index 7afcba232989..8b365b8e94c8 100644
--- a/nixos/modules/services/networking/wireguard-networkd.nix
+++ b/nixos/modules/services/networking/wireguard-networkd.nix
@@ -109,19 +109,12 @@ let
       # networkd doesn't automatically refresh peer endpoints.
       # See: https://github.com/systemd/systemd/issues/9911
       script = ''
-        touch /etc/systemd/network/40-${name}.netdev
+        mkdir -p /run/systemd/network/40-${name}.netdev.d
+        touch /run/systemd/network/40-${name}.netdev.d/refresh.conf
         networkctl reload
       '';
     };
 
-  # netdev config must be a real file (not a symlink to a store file)
-  # so the refresh service can 'touch' it.
-  generateRefreshNetdevMode =
-    name: interface:
-    nameValuePair "systemd/network/40-${name}.netdev" {
-      mode = "0444";
-    };
-
 in
 {
   meta.maintainers = [ lib.maintainers.majiir ];
@@ -237,7 +230,6 @@ in
       networks = mapAttrs' generateNetwork cfg.interfaces;
     };
 
-    environment.etc = mapAttrs' generateRefreshNetdevMode refreshEnabledInterfaces;
     systemd.timers = mapAttrs' generateRefreshTimer refreshEnabledInterfaces;
     systemd.services = (mapAttrs' generateRefreshService refreshEnabledInterfaces) // {
       systemd-networkd.serviceConfig.LoadCredential = flatten (
