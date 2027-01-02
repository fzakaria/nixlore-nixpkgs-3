From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anubis: 1.29.0 -> 1.29.1
Date: Sat, 02 Jan 2027 09:14:57 +0000
Message-ID: <610494.patch.379df7adbad9@nixpkgs.nixlore.dev>
In-Reply-To: <610494@nixpkgs.nixlore.dev>
References: <610494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610494/commits/379df7adbad99d13fd52261166ceeaff6e2828f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anubis/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anubis/package.nix b/pkgs/by-name/an/anubis/package.nix
index 797fe58c20aa..a66104299538 100644
--- a/pkgs/by-name/an/anubis/package.nix
+++ b/pkgs/by-name/an/anubis/package.nix
@@ -19,13 +19,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "anubis";
-  version = "1.29.0";
+  version = "1.29.1";
 
   src = fetchFromGitHub {
     owner = "TecharoHQ";
     repo = "anubis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3a9KoaYOHsZvj+j5AsHt81g+3oz2UabJnyCzHWdHgNc=";
+    hash = "sha256-p1uomnRhND/cqUyeZHrEz/SMgkMbIoxTnT+HwfhaHbA=";
   };
 
   vendorHash = "sha256-6zQRU3/xIRVzMGBeisQ035NzVPWQBFK+jW09t6KOfTY=";
@@ -33,7 +33,7 @@ buildGo127Module (finalAttrs: {
   npmDeps = fetchNpmDeps {
     name = "anubis-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-N0R2wLcAiWKDiShS6yeRG2F/TrgPROnq4CxarwqFDWM=";
+    hash = "sha256-bfPWVA0+I7eV3V+elG7YatyRyMZTonS+MMVlAjyaI4M=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
