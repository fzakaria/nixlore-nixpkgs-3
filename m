From: "Nima Kalantar" <nima.kalantar@focusrite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.illuminance: remove obsolete integration
Date: Sun, 20 Dec 2026 17:46:49 +0000
Message-ID: <605141.patch.0b6c023fda69@nixpkgs.nixlore.dev>
In-Reply-To: <605141@nixpkgs.nixlore.dev>
References: <605141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605141/commits/0b6c023fda691566158b3bd221bcffe21b46c93c
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream says it is obsolete in favour of Solar Illuminance. The attribute is
kept as an alias that warns on instantiation and points at the successor; the
two are different domains, so a config entry still has to be moved in Home
Assistant.

Assisted-by: pi (deepseek-v4.1-flash)
---
 .../custom-components/aliases.nix             |  3 ++-
 .../custom-components/illuminance/package.nix | 26 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 3 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-components/illuminance/package.nix

diff --git a/pkgs/servers/home-assistant/custom-components/aliases.nix b/pkgs/servers/home-assistant/custom-components/aliases.nix
index 7f8d1d143f31..b5dceda11a74 100644
--- a/pkgs/servers/home-assistant/custom-components/aliases.nix
+++ b/pkgs/servers/home-assistant/custom-components/aliases.nix
@@ -1,7 +1,8 @@
 # Removed or renamed home-assistant custom components
 
-_self: {
+lib: self: {
   # keep-sorted start case=no numeric=yes block=yes
+  illuminance = lib.warnOnInstantiate "home-assistant-custom-components.illuminance is obsolete upstream and has been replaced by home-assistant-custom-components.solar_illuminance. It is a different integration with a different domain (\`solar_illuminance\`), so the Home Assistant config entry has to be migrated too." self.solar_illuminance; # Added 2026-12-20
   volkswagencarnet = throw "home-assistant-custom-lovelace-modules.volkswagencarnet has been removed because it is broken. See <https://github.com/robinostlund/homeassistant-volkswagencarnet/issues/989> for more details."; # Added 2026-11-06
   volvo_cars = throw "home-assistant-custom-components.volvo_cars has been removed because upstream archived it in favour of the official Home Assistant `volvo` integration; use `services.home-assistant.extraComponents = [ \"volvo\" ];` instead. See <https://github.com/thomasddn/ha-volvo-cars> for more details."; # Added 2026-12-07
   # keep-sorted end
diff --git a/pkgs/servers/home-assistant/custom-components/illuminance/package.nix b/pkgs/servers/home-assistant/custom-components/illuminance/package.nix
deleted file mode 100644
index 5850f0dc4094..000000000000
--- a/pkgs/servers/home-assistant/custom-components/illuminance/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  lib,
-  buildHomeAssistantComponent,
-  fetchFromGitHub,
-}:
-
-buildHomeAssistantComponent rec {
-  owner = "pnbruckner";
-  domain = "illuminance";
-  version = "5.9.1";
-
-  src = fetchFromGitHub {
-    inherit owner;
-    repo = "ha-illuminance";
-    tag = version;
-    hash = "sha256-xYHQShpLO5a5cmMzfY0qaJF9NTLhuMMPCnCvMV9rZ3I=";
-  };
-
-  meta = {
-    changelog = "https://github.com/pnbruckner/ha-illuminance/releases/tag/${version}";
-    description = "Estimate outdoor illuminance from weather data";
-    homepage = "https://github.com/pnbruckner/ha-illuminance";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ nimakalantar ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41539452de06..dca2ac3a1e71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6578,7 +6578,7 @@ with pkgs;
           directory = ../servers/home-assistant/custom-components;
         };
 
-        aliases = import ../servers/home-assistant/custom-components/aliases.nix self;
+        aliases = import ../servers/home-assistant/custom-components/aliases.nix lib self;
       in
       packages // (lib.optionalAttrs config.allowAliases aliases)
     )
