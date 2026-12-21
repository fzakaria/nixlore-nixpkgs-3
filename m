From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] linux/kernel: let LEDS_TRIGGERS_HW_CHANGED follow its Kconfig default
Date: Mon, 21 Dec 2026 23:11:53 +0000
Message-ID: <605757.patch.2ce9d002799f@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757/commits/2ce9d002799f055d21f98ed0509b901f84ff7dce
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Linux 7.4 defaults this option to LEDS_BRIGHTNESS_HW_CHANGED. With
defaults resolved after overrides, changing the brightness setting now
also updates the trigger setting unless explicitly overridden.

Assisted-by: Codex with GPT-6.3-astra
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index b26188de1a2f..b35879bc400f 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1315,8 +1315,6 @@ let
 
         # Expose brightness_hw_changed for LEDs changed by firmware, e.g. keyboard backlight hotkeys
         LEDS_BRIGHTNESS_HW_CHANGED = yes;
-        # Defaults to LEDS_BRIGHTNESS_HW_CHANGED
-        LEDS_TRIGGERS_HW_CHANGED = whenAtLeast "7.4" yes;
 
         KEXEC_FILE = option yes;
         KEXEC_JUMP = option yes;
