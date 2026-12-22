From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.weather-radar-card: 4.1.0 -> 4.1.1
Date: Tue, 22 Dec 2026 08:15:25 +0000
Message-ID: <605907.patch.dad41615a489@nixpkgs.nixlore.dev>
In-Reply-To: <605907@nixpkgs.nixlore.dev>
References: <605907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605907/commits/dad41615a489ea92f6fb4d89be98cd05a7d8c497
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-lovelace-modules/weather-radar-card/package.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
index 711a901fceb8..80a6a0f6ee0d 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/weather-radar-card/package.nix
@@ -7,13 +7,13 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "weather-radar-card";
-  version = "4.1.0";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "jpettitt";
     repo = "weather-radar-card";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WLyJxhllJ/Wbe6LDOkQsq+xPR2rLrKyp82QZgbicYhE=";
+    hash = "sha256-xKT+0xHb8WCndTt1iilWOuOXj7IE9osX3QtXrqmxQB8=";
   };
 
   postPatch = ''
@@ -23,7 +23,7 @@ buildNpmPackage (finalAttrs: {
 
   npmDepsFetcherVersion = 2;
   npmFlags = [ "--legacy-peer-deps" ];
-  npmDepsHash = "sha256-3ic2FFq58f6T0FhNHFWB+sbdqx5+1MzbZ7EGxM6Vmms=";
+  npmDepsHash = "sha256-K3W/Bsji0vK7h1nwwm7Ef/kVAeCkICfe9HlV9yiovE0=";
 
   installPhase = ''
     runHook preInstall
