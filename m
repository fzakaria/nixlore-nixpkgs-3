From: "Maximilian Bode" <maximilian.bode@tngtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flink: 1.5.0 -> 1.6.0
Date: Fri, 14 Sep 2018 16:36:27 +0000
Message-ID: <46659.patch.3de8769c87bd@nixpkgs.nixlore.dev>
In-Reply-To: <46659@nixpkgs.nixlore.dev>
References: <46659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46659/commits/3de8769c87bd54ff5e61a0cfbe28adeb2c904a37
X-GitHub-Login: mbode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/flink/default.nix | 8 +++++++-
 pkgs/top-level/all-packages.nix                        | 1 +
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/flink/default.nix b/pkgs/applications/networking/cluster/flink/default.nix
index 402a03b77f4a..b23b730a1cab 100644
--- a/pkgs/applications/networking/cluster/flink/default.nix
+++ b/pkgs/applications/networking/cluster/flink/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, makeWrapper, jre
-, version ? "1.5" }:
+, version ? "1.6" }:
 
 let
   versionMap = {
@@ -21,6 +21,12 @@ let
       sha256 = "0n5023dj8ivmbhqxmb3abmfh3ahb9vmcywq5i0ll5p7xxcw2c1cv";
       hadoopBundle = "";
     };
+    "1.6" = {
+      flinkVersion = "1.6.0";
+      scalaVersion = "2.11";
+      sha256 = "18fnpldzs36qx7myr9rmym9g9p3qkgnd1z3lfkpbaw590ddaqr9i";
+      hadoopBundle = "";
+    };
   };
 in
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6c3295c1258f..01b97588293b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16338,6 +16338,7 @@ with pkgs;
   flink = callPackage ../applications/networking/cluster/flink { };
   flink_1_3 = flink.override { version = "1.3"; };
   flink_1_4 = flink.override { version = "1.4"; };
+  flink_1_5 = flink.override { version = "1.5"; };
 
   fluidsynth = callPackage ../applications/audio/fluidsynth {
      inherit (darwin.apple_sdk.frameworks) AudioUnit CoreAudio CoreMIDI CoreServices;
