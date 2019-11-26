From: "Kyle Copperfield" <kmcopper@danwin1210.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] [19.09] openvswitch: use lts for backport
Date: Tue, 26 Nov 2019 09:17:20 +0000
Message-ID: <74256.patch.e091a2aadb6b@nixpkgs.nixlore.dev>
In-Reply-To: <74256@nixpkgs.nixlore.dev>
References: <74256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74256/commits/e091a2aadb6b77b48f7342e7baf2524f3c94d067
X-GitHub-Login: kmcopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defaults openvswitch in release channel to using 2.5.9 the latest bugfix
release for that channel.
Allows optional selection of latest openvswitch release by
selecting virtualisation.vswitch.package = pkgs.openvswitch
---
 nixos/modules/virtualisation/openvswitch.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
index 6b8ad83661fe..6dd238cfce5d 100644
--- a/nixos/modules/virtualisation/openvswitch.nix
+++ b/nixos/modules/virtualisation/openvswitch.nix
@@ -30,8 +30,8 @@ in {
 
     package = mkOption {
       type = types.package;
-      default = pkgs.openvswitch;
-      defaultText = "pkgs.openvswitch";
+      default = pkgs.openvswitch-lts;
+      defaultText = "pkgs.openvswitch-lts";
       description = ''
         Open vSwitch package to use.
       '';
