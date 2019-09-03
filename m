From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos:hardware.deviceTree build enum automatically
Date: Tue, 03 Sep 2019 07:33:50 +0000
Message-ID: <67989.patch.0741e6d590d3@nixpkgs.nixlore.dev>
In-Reply-To: <67989@nixpkgs.nixlore.dev>
References: <67989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67989/commits/0741e6d590d3533ae3cf3ac269d0057252700e83
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/device-tree.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index 5a6a68d4d449..fc221bfe2bea 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -58,7 +58,7 @@ in {
         # see https://github.com/raspberrypi/linux/issues/3198
         builder = mkOption {
           default = "dtc";
-          type = types.enum [ "dtc" "dtmerge" ];
+          type = types.enum (attrNames builders);
           description = ''
             Whether to use `dtc` or `dtmerge` to build the overlay. Use of
             parameters and some Raspberry Pi overlays require `dtmerge`, but
