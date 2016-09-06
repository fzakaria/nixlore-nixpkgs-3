From: "Sergiu Ivanov" <sivanov@colimite.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adb-sync: Make platforms correspond to those of androidsdk (main dependency).
Date: Tue, 06 Sep 2016 22:01:04 +0000
Message-ID: <18375.patch.9d3172f140b4@nixpkgs.nixlore.dev>
In-Reply-To: <18375@nixpkgs.nixlore.dev>
References: <18375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18375/commits/9d3172f140b42d1d27aaa840690a2095830fdfa6
X-GitHub-Login: scolobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/adb-sync/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/mobile/adb-sync/default.nix b/pkgs/development/mobile/adb-sync/default.nix
index f4adad3ba2b5..834460748ca2 100644
--- a/pkgs/development/mobile/adb-sync/default.nix
+++ b/pkgs/development/mobile/adb-sync/default.nix
@@ -10,8 +10,6 @@ stdenv.mkDerivation rec {
     sha256 = "1y016bjky5sn58v91jyqfz7vw8qfqnfhb9s9jd32k8y29hy5vy4d";
   };
 
-  preferLocalBuild = true;
-
   buildInputs = [ python androidsdk makeWrapper ];
 
   phases = "installPhase";
@@ -27,7 +25,8 @@ stdenv.mkDerivation rec {
     description = "A tool to synchronise files between a PC and an Android devices using ADB (Android Debug Bridge)";
     homepage = "https://github.com/google/adb-sync";
     license = licenses.asl20;
-    platforms = platforms.all;
+    platforms = platforms.unix;
+    hydraPlatforms = [];
     maintainers = with maintainers; [ scolobb ];
   };
 }
