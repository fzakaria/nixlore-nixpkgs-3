From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/hardware.deviceTree: improve description
Date: Tue, 03 Sep 2019 07:33:51 +0000
Message-ID: <67989.patch.38802dc11697@nixpkgs.nixlore.dev>
In-Reply-To: <67989@nixpkgs.nixlore.dev>
References: <67989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67989/commits/38802dc11697f0019dd742180a0d7718976be7ba
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/device-tree.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
index fc221bfe2bea..793222396142 100644
--- a/nixos/modules/hardware/device-tree.nix
+++ b/nixos/modules/hardware/device-tree.nix
@@ -8,7 +8,10 @@ let
     options = {
       overlay = mkOption {
         type = types.either (types.enum [ "-" ]) types.path;
-        description = "The overlay file to apply";
+        description = ''
+          The overlay file to apply, or '-' to apply parameters to the current
+          device-tree.
+        '';
         example = literalExample "[\"\${pkgs.deviceTree_rpi.overlays}/w1-gpio.dtbo\"]";
       };
       params = mkOption {
