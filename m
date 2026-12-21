From: "Rasheeq Azad" <rasheeqazad@howtonotwin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: Allow any nonnegative integer in consoleMode
Date: Mon, 21 Dec 2026 21:18:35 +0000
Message-ID: <605718.patch.99f2782c807b@nixpkgs.nixlore.dev>
In-Reply-To: <605718@nixpkgs.nixlore.dev>
References: <605718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605718/commits/99f2782c807b452275cb03c10c31136bd403793f
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old type allowed only 0, 1, 2, 5, and the systemd-boot special
strings. This was too restrictive, since the target device may in fact
have a better mode available that is not reachable from any of these
settings. Relax the type to any unsigned integer or one of the special
strings, and coerce string values to integers for compatibility.
---
 .../boot/loader/systemd-boot/systemd-boot.nix | 36 +++++++++++--------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 31590bb1101b..5c0a5b956924 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -272,26 +272,32 @@ in
     consoleMode = mkOption {
       default = "keep";
 
-      type = types.enum [
-        "0"
-        "1"
-        "2"
-        "5"
-        "auto"
-        "max"
-        "keep"
-      ];
+      type = types.either (types.coercedTo (types.strMatching "[0-9]*") lib.toInt types.ints.unsigned) (
+        types.enum [
+          "auto"
+          "max"
+          "keep"
+        ]
+      );
 
       description = ''
-        The resolution of the console. The following values are valid:
-
-        - `"0"`: Standard UEFI 80x25 mode
-        - `"1"`: 80x50 mode, not supported by all devices
-        - `"2"`: The first non-standard mode provided by the device firmware, if any
-        - `"5"`: Applicable for SteamDeck where this mode represent horizontal mode
+        An integer selecting one of the console resolutions supported by the
+        device (non-standard values may not work on all devices!), or a special
+        string interpreted by systemd-boot. Some possibilities are:
+
+        - `0`: Standard UEFI 80x25 mode
+        - `1`: 80x50 mode, not supported by all devices
+        - `2`: The first non-standard mode provided by the device firmware, if any
+        - `5`: On the SteamDeck, horizontal mode
         - `"auto"`: Pick a suitable mode automatically using heuristics
         - `"max"`: Pick the highest-numbered available mode
         - `"keep"`: Keep the mode selected by firmware (the default)
+
+        Note that pressing "r" in the boot menu will cause systemd-boot to cycle
+        through the supported modes and save the final choice to an EFI
+        variable. That variable will take precedence over this option for
+        subsequent boots. Pressing "R" will make systemd-boot forget the saved
+        choice and start using the value configured here again.
       '';
     };
 
