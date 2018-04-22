From: "Uli Baum" <xeji@cat3.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/tests/predicatble-interface-names: stateVersion = 18.09
Date: Sun, 22 Apr 2018 09:26:48 +0000
Message-ID: <39329.patch.f689b511495f@nixpkgs.nixlore.dev>
In-Reply-To: <39329@nixpkgs.nixlore.dev>
References: <39329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39329/commits/f689b511495f2b8c386094febc5c07e8f17a2cee
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- test new implementation with system.stateVersion = 18.09
- enable initrd networking to see interface names in logs
---
 nixos/tests/predictable-interface-names.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
index 0d73436c1c3f..4b13d4072289 100644
--- a/nixos/tests/predictable-interface-names.nix
+++ b/nixos/tests/predictable-interface-names.nix
@@ -13,6 +13,11 @@ in pkgs.lib.listToAttrs (pkgs.lib.crossLists (predictable: withNetworkd: {
       networking.usePredictableInterfaceNames = lib.mkForce predictable;
       networking.useNetworkd = withNetworkd;
       networking.dhcpcd.enable = !withNetworkd;
+      # So we can see the initrd device names in the log
+      # although we don't add an automated test here
+      boot.initrd.network.enable = true;
+      # test new behavior for 18.09
+      system.stateVersion = "18.09";
     };
 
     testScript = ''
