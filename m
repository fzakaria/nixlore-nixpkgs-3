From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkmanager: default to internal
Date: Wed, 09 Oct 2019 22:07:41 +0000
Message-ID: <70884.patch.18b5af08c20c@nixpkgs.nixlore.dev>
In-Reply-To: <70884@nixpkgs.nixlore.dev>
References: <70884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70884/commits/18b5af08c20cfce22807c9e1048cd6af7da210d3
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been the default since they switched to meson [0] and I don't think
we should diverge from upstream's defaults.

[0]: https://gitlab.freedesktop.org/NetworkManager/NetworkManager/blob/1.18.2/meson_options.txt#L58
---
 nixos/modules/services/networking/networkmanager.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 484de8857702..70c0aa22070c 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -197,7 +197,7 @@ in {
 
       dhcp = mkOption {
         type = types.enum [ "dhclient" "dhcpcd" "internal" ];
-        default = "dhclient";
+        default = "internal";
         description = ''
           Which program (or internal library) should be used for DHCP.
         '';
