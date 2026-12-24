From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] nixos/systemd: load udev rules from systemd credentials
Date: Thu, 24 Dec 2026 09:06:12 +0000
Message-ID: <606823.patch.fbed04c34877@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/fbed04c34877b66414b53647b5d9716e06132819
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090612.XBGDFirtxmT_WcRrE2rgPXnxeMe2k_lAmZxgoZab2hc@z>

Enables systemd-udev-load-credentials.service, which creates udev rules
based on systemd credentials.
---
 nixos/modules/services/hardware/udev.nix | 1 +
 nixos/modules/system/boot/systemd.nix    | 1 +
 2 files changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
index f9d145507f53..9ddba95b41e0 100644
--- a/nixos/modules/services/hardware/udev.nix
+++ b/nixos/modules/services/hardware/udev.nix
@@ -452,6 +452,7 @@ in
       "systemd-udevd-kernel.socket"
       "systemd-udevd-varlink.socket"
       "systemd-udevd.service"
+      "systemd-udev-load-credentials.service"
       "systemd-udev-trigger.service"
     ];
     boot.initrd.systemd.storePaths = [
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 8aa463fd50d0..57629a2a92e1 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -67,6 +67,7 @@ let
     "systemd-udevd-kernel.socket"
     "systemd-udevd-varlink.socket"
     "systemd-udevd.service"
+    "systemd-udev-load-credentials.service"
   ]
   ++ (optional (!config.boot.isContainer) "systemd-udev-trigger.service")
   ++ [
