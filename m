From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pcscd: copy reader.conf.d/nixos.conf instead of linking it
Date: Wed, 30 Dec 2026 11:08:14 +0000
Message-ID: <609390.patch.1c28f4e0ba4f@nixpkgs.nixlore.dev>
In-Reply-To: <609390@nixpkgs.nixlore.dev>
References: <609390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609390/commits/1c28f4e0ba4f0903a1385b58b1b8e0feba670fe5
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 nixos/modules/services/hardware/pcscd.nix | 6 +++++-
 nixos/tests/pcsclite.nix                  | 5 +++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index d01da13f4fd7..7d1e1c9f0b31 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -102,7 +102,11 @@ in
   };
 
   config = lib.mkIf config.services.pcscd.enable {
-    environment.etc."reader.conf.d/nixos.conf".source = cfgFile;
+    environment.etc."reader.conf.d/nixos.conf" = {
+      source = cfgFile;
+      # A copy, not a symlink: pcscd skips non-regular files in reader.conf.d.
+      mode = "0444";
+    };
 
     environment.systemPackages = [ cfg.package ];
     systemd.packages = [ cfg.package ];
diff --git a/nixos/tests/pcsclite.nix b/nixos/tests/pcsclite.nix
index de70e7fb9313..c20f285a4e78 100644
--- a/nixos/tests/pcsclite.nix
+++ b/nixos/tests/pcsclite.nix
@@ -17,6 +17,8 @@
         services.pcscd = {
           enable = true;
         };
+        # A reader declared in /etc/reader.conf.d (services.pcscd.readerConfigs).
+        services.vsmartcard-vpcd.enable = true;
       };
   };
 
@@ -25,5 +27,8 @@
 
     with subtest("client can connect"):
         machine.succeed("pcsc_scan -r")
+
+    with subtest("readers from readerConfigs are loaded"):
+        machine.wait_until_succeeds("pcsc_scan -r | grep 'Virtual PCD'", timeout=30)
   '';
 }
