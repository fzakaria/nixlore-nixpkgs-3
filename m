From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spacetimedb: 2.18.0 -> 2.19.0
Date: Mon, 21 Dec 2026 11:51:50 +0000
Message-ID: <605472.patch.33bc69ea6516@nixpkgs.nixlore.dev>
In-Reply-To: <605472@nixpkgs.nixlore.dev>
References: <605472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605472/commits/33bc69ea651615dd15479fc09cc48b4541bcc21c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spacetimedb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spacetimedb/package.nix b/pkgs/by-name/sp/spacetimedb/package.nix
index 9f2df81c5a55..33a08bd0c622 100644
--- a/pkgs/by-name/sp/spacetimedb/package.nix
+++ b/pkgs/by-name/sp/spacetimedb/package.nix
@@ -19,20 +19,20 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "spacetimedb";
-  version = "2.18.0";
+  version = "2.19.0";
 
   src = fetchFromGitHub {
     owner = "clockworklabs";
     repo = "spacetimedb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cSyozSA9G0gxccxlxyZHn8UqsUsPdKcn7GVWBXosJWY=";
+    hash = "sha256-2mKcBEDMQMaamUDo5a0FZb8kU905pmEoDt4RLSJIxwo=";
   };
 
   cargoPatches = [
     ./update-git2.patch
   ];
 
-  cargoHash = "sha256-OdJM47Eo09MN06ZLEVwzgmTXoT6p6n89i3T/kEebRtw=";
+  cargoHash = "sha256-She22/ZDxeZtEPm7sc3AhX135GrQSVreQhZWSgsc8QI=";
 
   postPatch = ''
     substituteInPlace crates/cli/src/schema_extract/tests.rs \
