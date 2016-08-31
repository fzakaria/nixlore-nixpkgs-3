From: "Mango Chutney" <team@mangochutney.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Don't break grow-partition
Date: Wed, 31 Aug 2016 03:09:14 +0000
Message-ID: <18139.patch.40d2fa2a1b1b@nixpkgs.nixlore.dev>
In-Reply-To: <18139@nixpkgs.nixlore.dev>
References: <18139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18139/commits/40d2fa2a1b1b6bc0210c58f96533611363490536
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/grow-partition.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/virtualisation/grow-partition.nix b/nixos/modules/virtualisation/grow-partition.nix
index 345479051664..abc2e766959e 100644
--- a/nixos/modules/virtualisation/grow-partition.nix
+++ b/nixos/modules/virtualisation/grow-partition.nix
@@ -4,6 +4,8 @@
 
 { config, lib, pkgs, ... }:
 
+with lib;
+
 {
 
   options = {
