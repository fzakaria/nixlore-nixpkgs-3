From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/{journald-gateway,journald-upload}: assert systemd withRemote
Date: Tue, 29 Dec 2026 12:28:01 +0000
Message-ID: <608913.patch.b54a5f92f6f9@nixpkgs.nixlore.dev>
In-Reply-To: <608913@nixpkgs.nixlore.dev>
References: <608913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608913/commits/b54a5f92f6f9ce8eee172b004d5b4f9d12c5ab4b
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/journald-gateway.nix | 7 +++++++
 nixos/modules/system/boot/systemd/journald-upload.nix  | 7 +++++++
 pkgs/os-specific/linux/systemd/default.nix             | 1 +
 3 files changed, 15 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/journald-gateway.nix b/nixos/modules/system/boot/systemd/journald-gateway.nix
index 804b09b074bd..dd29a1016d14 100644
--- a/nixos/modules/system/boot/systemd/journald-gateway.nix
+++ b/nixos/modules/system/boot/systemd/journald-gateway.nix
@@ -80,6 +80,13 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.systemd.package.withRemote;
+        message = "`systemd` package is built without journal remote support. Consider setting `systemd.package = pkgs.systemd.override { withRemote = true; }`";
+      }
+    ];
+
     systemd.additionalUpstreamSystemUnits = [
       "systemd-journal-gatewayd.socket"
       "systemd-journal-gatewayd.service"
diff --git a/nixos/modules/system/boot/systemd/journald-upload.nix b/nixos/modules/system/boot/systemd/journald-upload.nix
index b18bfd1c141d..61d8fed9853a 100644
--- a/nixos/modules/system/boot/systemd/journald-upload.nix
+++ b/nixos/modules/system/boot/systemd/journald-upload.nix
@@ -99,6 +99,13 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = config.systemd.package.withRemote;
+        message = "`systemd` package is built without journal remote support. Consider setting `systemd.package = pkgs.systemd.override { withRemote = true; }`";
+      }
+    ];
+
     systemd.additionalUpstreamSystemUnits = [ "systemd-journal-upload.service" ];
 
     systemd.services."systemd-journal-upload" = {
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index e9d7e86a97ab..60a5ab27b8f1 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -725,6 +725,7 @@ stdenv.mkDerivation (finalAttrs: {
       withNsresourced
       withMountfsd
       withNspawn
+      withRemote
       withRepart
       withPortabled
       withStorage
