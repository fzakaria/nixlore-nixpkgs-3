From: "xqtc" <tila@heroin.trade>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/networkd: reload when netdev config changes
Date: Tue, 15 Dec 2026 18:15:29 +0000
Message-ID: <602892.patch.62905b401508@nixpkgs.nixlore.dev>
In-Reply-To: <602892@nixpkgs.nixlore.dev>
References: <602892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602892/commits/62905b4015088edd39c7ca502089e30bc3abb8c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd v257 introduced graceful reloads of netdevs
see here: https://github.com/systemd/systemd/releases/tag/v257

(cherry picked from commit 8099259ff0c75126adaa3e679a1a6ab4fd319975)
---
 nixos/modules/system/boot/networkd.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index c812a9dc6479..3eb0a58344d9 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -4233,7 +4233,8 @@ let
 
         systemd.services.systemd-networkd =
           let
-            isReloadableUnitFileName = unitFileName: strings.hasSuffix ".network" unitFileName;
+            isReloadableUnitFileName =
+              unitFileName: strings.hasSuffix ".network" unitFileName || strings.hasSuffix ".netdev" unitFileName;
             reloadableUnitFiles = attrsets.filterAttrs (k: v: isReloadableUnitFileName k) unitFiles;
             nonReloadableUnitFiles = attrsets.filterAttrs (k: v: !isReloadableUnitFileName k) unitFiles;
             unitFileSources = unitFiles: map (x: x.source) (attrValues unitFiles);
