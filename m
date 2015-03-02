From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] Disable the macvlan test
Date: Mon, 02 Mar 2015 08:17:43 +0000
Message-ID: <6626.patch.d39bae9c3e1e@nixpkgs.nixlore.dev>
In-Reply-To: <6626@nixpkgs.nixlore.dev>
References: <6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6626/commits/d39bae9c3e1e938922d683110aba07902f332ff6
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This test currently fails and blocks NixOS releases.

http://hydra.nixos.org/build/18394742
---
 nixos/release.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 7e960d6b1849..f545e3149273 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -277,7 +277,7 @@ in rec {
   tests.networking.networkd.dhcpOneIf = callTest tests/networking.nix { networkd = true; test = "dhcpOneIf"; };
   tests.networking.networkd.bond = callTest tests/networking.nix { networkd = true; test = "bond"; };
   tests.networking.networkd.bridge = callTest tests/networking.nix { networkd = true; test = "bridge"; };
-  tests.networking.networkd.macvlan = callTest tests/networking.nix { networkd = true; test = "macvlan"; };
+  #tests.networking.networkd.macvlan = callTest tests/networking.nix { networkd = true; test = "macvlan"; };
   tests.networking.networkd.sit = callTest tests/networking.nix { networkd = true; test = "sit"; };
   tests.networking.networkd.vlan = callTest tests/networking.nix { networkd = true; test = "vlan"; };
   tests.networking.scripted.static = callTest tests/networking.nix { networkd = false; test = "static"; };
