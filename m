From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artalk: 2.10.1-unstable-2026-12-07 -> 2.11.0
Date: Mon, 21 Dec 2026 21:21:28 +0000
Message-ID: <605719.patch.b629e6718f63@nixpkgs.nixlore.dev>
In-Reply-To: <605719@nixpkgs.nixlore.dev>
References: <605719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605719/commits/b629e6718f631870e41b52cb7e42d06a8f431d62
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artalk/frontend.nix |  6 +++---
 pkgs/by-name/ar/artalk/package.nix  | 11 +++++------
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ar/artalk/frontend.nix b/pkgs/by-name/ar/artalk/frontend.nix
index dccbc75579b9..d1af7908bdc4 100644
--- a/pkgs/by-name/ar/artalk/frontend.nix
+++ b/pkgs/by-name/ar/artalk/frontend.nix
@@ -23,7 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 4;
-    hash = "sha256-rs3isWKlV+RGA3shYZZpNImn9xJ67vpXoJmQoO6y2cE=";
+    hash = "sha256-F8cjMvlZjGOdANJb3/1+eIQYn8eeJEJ8N3kR7hluTNA=";
   };
 
   # vite-plugin-checker spawns a chokidar watcher during the build, which on
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preBuild
 
     pnpm build:all
-    pnpm build:plugin-kit
+    pnpm build:plugins
     pnpm build:auth
 
     runHook postBuild
@@ -46,7 +46,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     mkdir -p $out/{dist/{i18n,plugins},sidebar}
 
     # dist
-    cp ./ui/artalk/dist/{Artalk,ArtalkLite}.{css,iife.js,js} $out/dist
+    cp ./ui/artalk/dist/{Artalk,ArtalkLite}.{css,js} $out/dist
     cp ./ui/artalk/dist/i18n/*.js $out/dist/i18n
     cp ./ui/plugin-*/dist/*.js $out/dist/plugins
 
diff --git a/pkgs/by-name/ar/artalk/package.nix b/pkgs/by-name/ar/artalk/package.nix
index 7489ec96e4b1..5a1cde3c7d40 100644
--- a/pkgs/by-name/ar/artalk/package.nix
+++ b/pkgs/by-name/ar/artalk/package.nix
@@ -13,23 +13,22 @@
 
 buildGoModule (finalAttrs: {
   pname = "artalk";
-  version = "2.10.1-unstable-2026-12-07";
+  version = "2.11.0";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ArtalkJS";
     repo = "artalk";
-    rev = "4608ed520ac7f21058b877f27e6fa8e23c094269";
-    hash = "sha256-xRUmpcGPAMsb+0UpVB//hDOCpcq1IQnrhyX0VvKER4A=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-1xDPDaJIf6OgEHpiayXfRAJOw8FijFwTS17O1qkhUY4=";
   };
 
-  vendorHash = "sha256-OMTCC+gADYwyvpGnzq24X2TG2TtdByXL8tPCFTYmUzU=";
+  vendorHash = "sha256-TQFriMsonHTcttbvinnOvRBbsx3sEe34rUejAW7g+tU=";
 
   ldflags = [
     "-s"
     "-X github.com/artalkjs/artalk/v2/internal/config.Version=v${finalAttrs.version}"
-    "-X github.com/artalkjs/artalk/v2/internal/config.buildCommitHash=${finalAttrs.src.rev}"
   ];
 
   preConfigure = ''
@@ -70,7 +69,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Self-hosted comment system";
     homepage = "https://github.com/ArtalkJS/Artalk";
-    changelog = "https://github.com/ArtalkJS/Artalk/compare/v2.10.1...${finalAttrs.src.rev}";
+    changelog = "https://github.com/ArtalkJS/Artalk/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ moraxyc ];
     mainProgram = "artalk";
