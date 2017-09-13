From: "Richard Yang" <richard.yang@dingji.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add the .nsapwn suffix to container settings files
Date: Wed, 13 Sep 2017 01:23:32 +0000
Message-ID: <29294.patch.570485e4b3c8@nixpkgs.nixlore.dev>
In-Reply-To: <29294@nixpkgs.nixlore.dev>
References: <29294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29294/commits/570485e4b3c83a587cd769a801322fd234bd989f
X-GitHub-Login: rdjy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suffix is required for the files to take effect,
see: man systemd.nspawn
---
 nixos/modules/system/boot/systemd-nspawn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
index 8fa9f8b795e5..5f856d62bf83 100644
--- a/nixos/modules/system/boot/systemd-nspawn.nix
+++ b/nixos/modules/system/boot/systemd-nspawn.nix
@@ -110,7 +110,7 @@ in {
 
   config =
     let
-      units = mapAttrs' (n: v: nameValuePair "${n}.nspawn" (instanceToUnit n v)) cfg;
+      units = mapAttrs' (n: v: nameValuePair "${n}.nspawn" (instanceToUnit "${n}.nspawn" v)) cfg;
     in mkIf (cfg != {}) {
 
       environment.etc."systemd/nspawn".source = generateUnits "nspawn" units [] [];
