From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/23] evolution-data-server: 3.62.1 -> 3.62.2
Date: Thu, 10 Dec 2026 21:53:04 +0000
Message-ID: <600515.patch.22b96c658b96@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/22b96c658b96c5156ceec8db5aa9bb0b9a5f75e0
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215304.egh7VwCVhhPh4zA9YGAUQ2LzI2lYzWrgay5qx3XgKT8@z>

https://gitlab.gnome.org/GNOME/evolution-data-server/-/compare/3.62.1...3.62.2
---
 .../evolution-data-server/hardcode-gsettings.patch   |  8 ++++----
 pkgs/by-name/ev/evolution-data-server/package.nix    | 12 ++----------
 2 files changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ev/evolution-data-server/hardcode-gsettings.patch b/pkgs/by-name/ev/evolution-data-server/hardcode-gsettings.patch
index 33815fced8df..dac0033e92a4 100644
--- a/pkgs/by-name/ev/evolution-data-server/hardcode-gsettings.patch
+++ b/pkgs/by-name/ev/evolution-data-server/hardcode-gsettings.patch
@@ -178,10 +178,10 @@ index 8bf2aed..5090738 100644
  	cbc->priv->update_alarms_id = 0;
  	cbc->priv->alarm_enabled = FALSE;
 diff --git a/src/calendar/backends/file/e-cal-backend-file.c b/src/calendar/backends/file/e-cal-backend-file.c
-index 67ea115..f0f5936 100644
+index 073d7c3..991f265 100644
 --- a/src/calendar/backends/file/e-cal-backend-file.c
 +++ b/src/calendar/backends/file/e-cal-backend-file.c
-@@ -3701,7 +3701,20 @@ e_cal_backend_file_receive_objects (ECalBackendSync *backend,
+@@ -3727,7 +3727,20 @@ e_cal_backend_file_receive_objects (ECalBackendSync *backend,
  			if (is_declined) {
  				GSettings *settings;
  
@@ -244,7 +244,7 @@ index a51c457..13cb4fe 100644
  		g_signal_connect_object (
  			watcher->priv->desktop_settings,
 diff --git a/src/calendar/libedata-cal/e-cal-meta-backend.c b/src/calendar/libedata-cal/e-cal-meta-backend.c
-index 6c080be..409852f 100644
+index 700db61..409b54a 100644
 --- a/src/calendar/libedata-cal/e-cal-meta-backend.c
 +++ b/src/calendar/libedata-cal/e-cal-meta-backend.c
 @@ -149,7 +149,18 @@ ecmb_is_power_saver_enabled (void)
@@ -267,7 +267,7 @@ index 6c080be..409852f 100644
  
  	if (g_settings_get_boolean (settings, "limit-operations-in-power-saver-mode")) {
  		GPowerProfileMonitor *power_monitor;
-@@ -2610,7 +2621,20 @@ ecmb_receive_object_sync (ECalMetaBackend *meta_backend,
+@@ -2611,7 +2622,20 @@ ecmb_receive_object_sync (ECalMetaBackend *meta_backend,
  			if (is_declined) {
  				GSettings *settings;
  
diff --git a/pkgs/by-name/ev/evolution-data-server/package.nix b/pkgs/by-name/ev/evolution-data-server/package.nix
index 36f2cce5a48a..bfddee6281a2 100644
--- a/pkgs/by-name/ev/evolution-data-server/package.nix
+++ b/pkgs/by-name/ev/evolution-data-server/package.nix
@@ -3,7 +3,6 @@
   lib,
   buildPackages,
   fetchurl,
-  fetchpatch,
   pkg-config,
   gnome,
   _experimental-update-script-combinators,
@@ -52,7 +51,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "evolution-data-server";
-  version = "3.62.1";
+  version = "3.62.2";
 
   outputs = [
     "out"
@@ -61,20 +60,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/evolution-data-server/${lib.versions.majorMinor finalAttrs.version}/evolution-data-server-${finalAttrs.version}.tar.xz";
-    hash = "sha256-t1yCNEXX0wvKeX7ukpgJ6NOJq7uNRx9orir2CXJ3nyY=";
+    hash = "sha256-eHL8IGtoLo/YiZuyUa2HkHBPe4Tzut5IcABRMzVzJT0=";
   };
 
   patches = [
     # Avoid using wrapper function, which the hardcode gsettings
     # patch generator cannot handle.
     ./drop-tentative-settings-constructor.patch
-
-    # Follow-up patch for CVE-2026-110777 fix
-    # https://gitlab.gnome.org/GNOME/evolution-data-server/-/issues/672
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/evolution-data-server/-/commit/15b3c521dd16d6b6f822332291b33f4b4cbb2db9.patch";
-      hash = "sha256-1wicY4s6jyRcLynRSPYHIXLlE2qxHbCQi61rokJKgzU=";
-    })
   ];
 
   prePatch = ''
