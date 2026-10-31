From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/28] ski: 0.7.3 -> 0.7.4
Date: Sat, 31 Oct 2026 20:47:04 +0000
Message-ID: <581531.patch.5eda798e74ac@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/5eda798e74ac5b33b73b7a7dbc9344af502071c4
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204704.MgZbfuV3QUJUK6qi0h2K7ObGxSBmlS1774-NSHubqSs@z>

---
 pkgs/by-name/sk/ski/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index d95b05afb9cc..b1935aa99417 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -17,6 +17,7 @@
   fontconfig,
   gnutar,
   p7zip,
+  libarchive,
   ffmpeg-headless,
   shared-mime-info,
   nix-update-script,
@@ -41,12 +42,13 @@ let
     fontconfig
     gnutar
     p7zip
+    libarchive
     ffmpeg-headless
   ];
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.3";
+  version = "0.7.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1CrApxGt918DKGKYDgqfaMg6y7fBHkrAKtR5MZzUKwo=";
+    hash = "sha256-m5BcyPq9GYZloKA3oNup3qzkqtq6yKwP05SY4UKsexY=";
   };
 
-  cargoHash = "sha256-fxK7dpzO3E8JAA4irltfuKBv5J/TjaUoYcUftTA0Jy4=";
+  cargoHash = "sha256-iJVJzo2VdxdkqOWBtLMutsRsbZKr4cXX5FQJ2i7+tiA=";
 
   nativeBuildInputs = [
     pkg-config
