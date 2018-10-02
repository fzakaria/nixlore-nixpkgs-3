From: "Erik Arvstedt" <erik.arvstedt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/predictable-interface-names: use minimal config profile
Date: Tue, 02 Oct 2018 15:57:40 +0000
Message-ID: <47664.patch.2df3f7b4e56c@nixpkgs.nixlore.dev>
In-Reply-To: <47664@nixpkgs.nixlore.dev>
References: <47664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47664/commits/2df3f7b4e56c88ad736b306a6db2dfa13af0477c
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/predictable-interface-names.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/predictable-interface-names.nix b/nixos/tests/predictable-interface-names.nix
index 0d73436c1c3f..c681230aeb23 100644
--- a/nixos/tests/predictable-interface-names.nix
+++ b/nixos/tests/predictable-interface-names.nix
@@ -10,6 +10,7 @@ in pkgs.lib.listToAttrs (pkgs.lib.crossLists (predictable: withNetworkd: {
     meta = {};
 
     machine = { lib, ... }: {
+      imports = [ ../modules/profiles/minimal.nix ];
       networking.usePredictableInterfaceNames = lib.mkForce predictable;
       networking.useNetworkd = withNetworkd;
       networking.dhcpcd.enable = !withNetworkd;
