From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 50/55] home-assistant-custom-lovelace-modules.weather-radar-card: 4.0.0 -> 4.1.0
Date: Sat, 19 Dec 2026 22:24:24 +0000
Message-ID: <604828.patch.61eddd3537b4@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/61eddd3537b472c87f40b6fa6c08afdd2b295ef8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222424.AeDthv46GlSLEjxLnRhyguWxHbAyIqwSSBcnDi-JHRk@z>

Diff: https://github.com/jpettitt/weather-radar-card/compare/v4.0.0...v4.1.0

Changelog: https://github.com/jpettitt/weather-radar-card/blob/refs/tags/v4.1.0/CHANGELOG.md
---
 .../custom-lovelace-modules/weather-radar-card/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
index f942a641ce09..711a901fceb8 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "weather-radar-card";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     owner = "jpettitt";
     repo = "weather-radar-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bt757cl8S3rPQbZbcCj2Icxm+ojtlCeaj3xBX/j4xi8=";
+    hash = "sha256-WLyJxhllJ/Wbe6LDOkQsq+xPR2rLrKyp82QZgbicYhE=";
   };
 
   postPatch = ''
@@ -23,7 +23,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsFetcherVersion = 2;
   npmFlags = [ "--legacy-peer-deps" ];
-  npmDepsHash = "sha256-pTs3PrXipuoJWAhCFx8I/diprSkl3o0wwbQmNIkuaSE=";
+  npmDepsHash = "sha256-3ic2FFq58f6T0FhNHFWB+sbdqx5+1MzbZ7EGxM6Vmms=";
 
   installPhase = ''
     runHook preInstall
