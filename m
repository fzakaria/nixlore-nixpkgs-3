From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add asahi team
Date: Sat, 02 Jan 2027 02:34:49 +0000
Message-ID: <610400.patch.6f3421dfd552@nixpkgs.nixlore.dev>
In-Reply-To: <610400@nixpkgs.nixlore.dev>
References: <610400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610400/commits/6f3421dfd5522ebd3f6f05e47506dee687ece356
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

People who maintain the various packages related to running NixOS on apple silicon
Most produced by AsahiLinux, hence the name.
---
 maintainers/team-list.nix                       | 11 +++++++++++
 nixos/modules/hardware/apple-touchbar.nix       |  2 ++
 pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix |  1 +
 pkgs/by-name/as/asahi-audio/package.nix         |  1 +
 pkgs/by-name/as/asahi-bless/package.nix         |  1 +
 pkgs/by-name/as/asahi-btsync/package.nix        |  1 +
 pkgs/by-name/as/asahi-fwextract/package.nix     |  1 +
 pkgs/by-name/as/asahi-nvram/package.nix         |  1 +
 pkgs/by-name/as/asahi-va-driver/package.nix     |  1 +
 pkgs/by-name/as/asahi-wifisync/package.nix      |  1 +
 pkgs/by-name/av/avd-fw/package.nix              |  1 +
 pkgs/by-name/m1/m1n1/package.nix                |  1 +
 pkgs/by-name/mu/muvm/package.nix                |  1 +
 pkgs/by-name/sp/speakersafetyd/package.nix      |  1 +
 pkgs/by-name/ti/tiny-dfr/package.nix            |  1 +
 15 files changed, 26 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 6bfcf68d0a4f..bdd86c627c02 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -65,6 +65,17 @@ with lib.maintainers;
     ];
   };
 
+  asahi = {
+    scope = "Maintain packages related to running NixOS on Apple Silicon";
+    shortName = "Asahi";
+    members = [
+      dramforever
+      flokli
+      sempiternal-aurora
+      yuka
+    ];
+  };
+
   bazel = {
     members = [
       cbley
diff --git a/nixos/modules/hardware/apple-touchbar.nix b/nixos/modules/hardware/apple-touchbar.nix
index 700ef173a907..6d84401b6841 100644
--- a/nixos/modules/hardware/apple-touchbar.nix
+++ b/nixos/modules/hardware/apple-touchbar.nix
@@ -40,4 +40,6 @@ in
     environment.etc."tiny-dfr/config.toml".source = cfgFile;
     systemd.services.tiny-dfr.restartTriggers = [ cfgFile ];
   };
+
+  meta.teams = [ lib.teams.asahi ];
 }
diff --git a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
index 189f06ad6e34..11b22dbdeebf 100644
--- a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
@@ -36,6 +36,7 @@ let
       changelog = "https://github.com/AsahiLinux/alsa-ucm-conf-asahi/releases/tag/${finalAttrs.src.tag}";
       license = lib.licenses.bsd3;
       maintainers = [ ];
+      teams = [ lib.teams.asahi ];
       platforms = [ "aarch64-linux" ];
     };
   });
diff --git a/pkgs/by-name/as/asahi-audio/package.nix b/pkgs/by-name/as/asahi-audio/package.nix
index be095acb4eaf..2e5b5e3d41c3 100644
--- a/pkgs/by-name/as/asahi-audio/package.nix
+++ b/pkgs/by-name/as/asahi-audio/package.nix
@@ -78,6 +78,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       flokli
       sempiternal-aurora
     ];
+    teams = [ lib.teams.asahi ];
     platforms = [ "aarch64-linux" ];
   };
 })
diff --git a/pkgs/by-name/as/asahi-bless/package.nix b/pkgs/by-name/as/asahi-bless/package.nix
index bcefdf640e23..871dd71b7236 100644
--- a/pkgs/by-name/as/asahi-bless/package.nix
+++ b/pkgs/by-name/as/asahi-bless/package.nix
@@ -26,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://crates.io/crates/asahi-bless";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lukaslihotzki ];
+    teams = [ lib.teams.asahi ];
     mainProgram = "asahi-bless";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/as/asahi-btsync/package.nix b/pkgs/by-name/as/asahi-btsync/package.nix
index 2c4f9bb415f8..04d72d3124c9 100644
--- a/pkgs/by-name/as/asahi-btsync/package.nix
+++ b/pkgs/by-name/as/asahi-btsync/package.nix
@@ -31,6 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://crates.io/crates/asahi-btsync";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lukaslihotzki ];
+    teams = [ lib.teams.asahi ];
     mainProgram = "asahi-btsync";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/as/asahi-fwextract/package.nix b/pkgs/by-name/as/asahi-fwextract/package.nix
index 30c72adc8542..34253b99fafe 100644
--- a/pkgs/by-name/as/asahi-fwextract/package.nix
+++ b/pkgs/by-name/as/asahi-fwextract/package.nix
@@ -41,6 +41,7 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/AsahiLinux/asahi-installer";
     license = lib.licenses.mit;
     maintainers = [ ];
+    teams = [ lib.teams.asahi ];
     mainProgram = "asahi-fwextract";
     platforms = [ "aarch64-linux" ];
   };
diff --git a/pkgs/by-name/as/asahi-nvram/package.nix b/pkgs/by-name/as/asahi-nvram/package.nix
index a56331c4ec2f..8b06e9d6d502 100644
--- a/pkgs/by-name/as/asahi-nvram/package.nix
+++ b/pkgs/by-name/as/asahi-nvram/package.nix
@@ -26,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://crates.io/crates/asahi-nvram";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lukaslihotzki ];
+    teams = [ lib.teams.asahi ];
     mainProgram = "asahi-nvram";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/as/asahi-va-driver/package.nix b/pkgs/by-name/as/asahi-va-driver/package.nix
index 6e697e6c0d29..4e54060caf65 100644
--- a/pkgs/by-name/as/asahi-va-driver/package.nix
+++ b/pkgs/by-name/as/asahi-va-driver/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
       flokli
       sempiternal-aurora
     ];
+    teams = [ lib.teams.asahi ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/as/asahi-wifisync/package.nix b/pkgs/by-name/as/asahi-wifisync/package.nix
index 23304483d168..5195ab3ea648 100644
--- a/pkgs/by-name/as/asahi-wifisync/package.nix
+++ b/pkgs/by-name/as/asahi-wifisync/package.nix
@@ -26,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://crates.io/crates/asahi-wifisync";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lukaslihotzki ];
+    teams = [ lib.teams.asahi ];
     mainProgram = "asahi-wifisync";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/av/avd-fw/package.nix b/pkgs/by-name/av/avd-fw/package.nix
index 44425b068b70..d0ae6f73a762 100644
--- a/pkgs/by-name/av/avd-fw/package.nix
+++ b/pkgs/by-name/av/avd-fw/package.nix
@@ -47,5 +47,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       sempiternal-aurora
       yuka
     ];
+    teams = [ lib.teams.asahi ];
   };
 })
diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
index 0a782ee61be1..da527c1342b7 100644
--- a/pkgs/by-name/m1/m1n1/package.nix
+++ b/pkgs/by-name/m1/m1n1/package.nix
@@ -156,6 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
       flokli
       sempiternal-aurora
     ];
+    teams = [ lib.teams.asahi ];
     platforms = [ "aarch64-linux" ];
   };
 })
diff --git a/pkgs/by-name/mu/muvm/package.nix b/pkgs/by-name/mu/muvm/package.nix
index 9bbff667f792..cff3cccec7cb 100644
--- a/pkgs/by-name/mu/muvm/package.nix
+++ b/pkgs/by-name/mu/muvm/package.nix
@@ -104,6 +104,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       RossComputerGuy
       nrabulinski
     ];
+    teams = [ lib.teams.asahi ];
     inherit (libkrun.meta) platforms;
     mainProgram = "muvm";
   };
diff --git a/pkgs/by-name/sp/speakersafetyd/package.nix b/pkgs/by-name/sp/speakersafetyd/package.nix
index f145713784cf..5376c4e045f2 100644
--- a/pkgs/by-name/sp/speakersafetyd/package.nix
+++ b/pkgs/by-name/sp/speakersafetyd/package.nix
@@ -61,6 +61,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       flokli
       yuka
     ];
+    teams = [ lib.teams.asahi ];
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ti/tiny-dfr/package.nix b/pkgs/by-name/ti/tiny-dfr/package.nix
index 539d5d9a2502..a3311be134a0 100644
--- a/pkgs/by-name/ti/tiny-dfr/package.nix
+++ b/pkgs/by-name/ti/tiny-dfr/package.nix
@@ -69,6 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     mainProgram = "tiny-dfr";
     maintainers = [ lib.maintainers.qyliss ];
+    teams = [ lib.teams.asahi ];
     platforms = lib.platforms.linux;
   };
 })
