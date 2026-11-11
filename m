From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/chrony: fix restoring system clock from RTC
Date: Wed, 11 Nov 2026 12:56:17 +0000
Message-ID: <586701.patch.eecd1ad75589@nixpkgs.nixlore.dev>
In-Reply-To: <586701@nixpkgs.nixlore.dev>
References: <586701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586701/commits/eecd1ad75589687c396bf0deedb818049189ce6b
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntp/chrony.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/ntp/chrony.nix b/nixos/modules/services/networking/ntp/chrony.nix
index d8d49552aa51..a64c62203459 100644
--- a/nixos/modules/services/networking/ntp/chrony.nix
+++ b/nixos/modules/services/networking/ntp/chrony.nix
@@ -32,10 +32,13 @@ let
 
     driftfile ${driftFile}
     keyfile ${keyFile}
-    ${lib.optionalString (cfg.enableRTCTrimming) "rtcfile ${rtcFile}"}
+    dumpdir /run/chrony
     ${lib.optionalString (cfg.enableNTS) "ntsdumpdir ${stateDir}"}
 
-    ${lib.optionalString (cfg.enableRTCTrimming) "rtcautotrim ${toString cfg.autotrimThreshold}"}
+    ${lib.optionalString (cfg.enableRTCTrimming) ''
+      rtcfile ${rtcFile}
+      rtcautotrim ${toString cfg.autotrimThreshold}
+    ''}
     ${lib.optionalString (!config.time.hardwareClockInLocalTime) "rtconutc"}
 
     ${cfg.extraConfig}
@@ -47,6 +50,10 @@ let
     "chrony"
     "-f"
     "${configFile}"
+    # Set the system clock on startup from RTC or driftfile.
+    "-s"
+    # Load saved sample histories of servers, refclocks and RTC.
+    "-r"
   ]
   ++ lib.optional cfg.enableMemoryLocking "-m"
   ++ cfg.extraFlags;
