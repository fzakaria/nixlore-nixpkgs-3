From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] voice
Date: Sat, 03 Mar 2018 14:20:11 +0000
Message-ID: <36248.patch.b731d824bb3e@nixpkgs.nixlore.dev>
In-Reply-To: <36248@nixpkgs.nixlore.dev>
References: <36248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36248/commits/b731d824bb3e100e9e0f415b22d6dbd2ec56a6f6
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/mycroft.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/modules/services/misc/mycroft.nix b/nixos/modules/services/misc/mycroft.nix
index 375bc8156a25..35762b6be265 100644
--- a/nixos/modules/services/misc/mycroft.nix
+++ b/nixos/modules/services/misc/mycroft.nix
@@ -17,6 +17,14 @@ in {
         Run mycroft as a system-wide service. You probably only want to do this on purpose-built hardware like a Raspberry Pi or similar.
       '';
     };
+
+    voice = lib.mkOption {
+      type = lib.enum [ "ap" "slt" "kal" "awb" "kal16" "rms" "awb_time" ];
+      default = "ap";
+      description = ''
+        The voice used by Mycroft.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
