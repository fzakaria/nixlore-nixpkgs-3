From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] kafka: Remove 0.8
Date: Thu, 02 Nov 2017 19:14:14 +0000
Message-ID: <31146.patch.30d4deccbdf4@nixpkgs.nixlore.dev>
In-Reply-To: <31146@nixpkgs.nixlore.dev>
References: <31146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31146/commits/30d4deccbdf4b1d9083f9db6a7fa953dda3b678d
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/apache-kafka/default.nix | 5 -----
 pkgs/top-level/all-packages.nix       | 1 -
 2 files changed, 6 deletions(-)

diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index 54784f6ff310..152e60455746 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -3,11 +3,6 @@
 
 let
   versionMap = {
-    "0.8" = {
-      kafkaVersion = "0.8.2.2";
-      scalaVersion = "2.10";
-      sha256 = "1azccf1k0nr8y1sfpjgqf9swyp87ypvgva68ci4kczwcx1z9d89v";
-    };
     "0.9" = {
       kafkaVersion = "0.9.0.1";
       scalaVersion = "2.11";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd96ade2f30c..085792f5394a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6860,7 +6860,6 @@ with pkgs;
   apacheAnt = callPackage ../development/tools/build-managers/apache-ant { };
 
   apacheKafka = apacheKafka_1_0;
-  apacheKafka_0_8 = callPackage ../servers/apache-kafka { majorVersion = "0.8"; };
   apacheKafka_0_9 = callPackage ../servers/apache-kafka { majorVersion = "0.9"; };
   apacheKafka_0_10 = callPackage ../servers/apache-kafka { majorVersion = "0.10"; };
   apacheKafka_0_11 = callPackage ../servers/apache-kafka { majorVersion = "0.11"; };
