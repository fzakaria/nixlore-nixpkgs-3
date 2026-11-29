From: "Birk Skyum" <birk.skyum@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/fastrpc: lead with the configuration example
Date: Sun, 29 Nov 2026 21:15:40 +0000
Message-ID: <595228.patch.a6c258919d60@nixpkgs.nixlore.dev>
In-Reply-To: <595228@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228/commits/a6c258919d60eff7e681115723a135c05005aca1
X-GitHub-Login: birkskyum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261129211540.RJTrRdhOxFN7zzyFGjbWy_bFvTPQxksbTV72bgZQ1q4@z>

Assisted-by: Codex (GPT-6.3 Astra)
---
 nixos/modules/services/hardware/fastrpc.md | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/hardware/fastrpc.md b/nixos/modules/services/hardware/fastrpc.md
index 4bf7ffc9d36c..148cd0e542d1 100644
--- a/nixos/modules/services/hardware/fastrpc.md
+++ b/nixos/modules/services/hardware/fastrpc.md
@@ -1,11 +1,5 @@
 # Qualcomm FastRPC {#module-services-fastrpc}
 
-[FastRPC](https://github.com/qualcomm/fastrpc) lets applications use Qualcomm Hexagon digital signal processors (DSPs).
-You need a kernel with FastRPC support and the DSP shells and libraries matching your board's firmware.
-
-Supply a local package with one directory per DSP domain, for example `lib/dsp/cdsp/`.
-The following configuration uses the model from the device tree selected by {option}`hardware.deviceTree.name` and gives the user `alice` access to the non-secure devices.
-
 ```nix
 { pkgs, ... }:
 {
@@ -18,6 +12,12 @@ The following configuration uses the model from the device tree selected by {opt
 }
 ```
 
+[FastRPC](https://github.com/qualcomm/fastrpc) lets applications use Qualcomm Hexagon digital signal processors (DSPs).
+You need a kernel with FastRPC support and the DSP shells and libraries matching your board's firmware.
+
+Supply a local package with one directory per DSP domain, for example `lib/dsp/cdsp/`.
+The example uses the model from the device tree selected by {option}`hardware.deviceTree.name` and gives the user `alice` access to the non-secure devices.
+
 If the bootloader selects the device tree, set {option}`services.fastrpc.machineName` to the exact model from `/proc/device-tree/model`.
 Use {option}`services.fastrpc.extraDspPackages` to add application libraries to individual domains.
 
