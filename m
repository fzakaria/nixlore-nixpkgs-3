From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] pantheon.elementary-calendar: 8.0.2 -> 9.0.0
Date: Mon, 21 Dec 2026 21:34:42 +0000
Message-ID: <605724.patch.02740698c941@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/02740698c941f176bdab955dbd18030d7f7ef5d0
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/calendar/compare/8.0.2...9.0.0
---
 .../apps/elementary-calendar/default.nix      | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/desktops/pantheon/apps/elementary-calendar/default.nix b/pkgs/desktops/pantheon/apps/elementary-calendar/default.nix
index 74b72ebecde4..bb4e98a1c082 100644
--- a/pkgs/desktops/pantheon/apps/elementary-calendar/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-calendar/default.nix
@@ -7,30 +7,30 @@
   ninja,
   pkg-config,
   vala,
-  wrapGAppsHook3,
-  clutter,
-  evolution-data-server,
+  wrapGAppsHook4,
+  evolution-data-server-gtk4,
   folks,
   geoclue2,
   geocode-glib_2,
-  granite,
-  gtk3,
-  libchamplain_libsoup3,
+  glib,
+  granite7,
+  gtk4,
+  libadwaita,
   libgee,
-  libhandy,
   libical,
-  libportal-gtk3,
+  libportal-gtk4,
+  libshumate,
 }:
 
 stdenv.mkDerivation rec {
   pname = "elementary-calendar";
-  version = "8.0.2";
+  version = "9.0.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "calendar";
     tag = version;
-    hash = "sha256-YFO+tMJsidp5Tq8mAobdc1VBHR2DuMJlEnwSg+mVScM=";
+    hash = "sha256-oLyxHj8JakWb+D+6qZe/VJI+YQsU3qO2wGO87Oo2cuU=";
   };
 
   nativeBuildInputs = [
@@ -38,22 +38,22 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     vala
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   buildInputs = [
-    clutter
-    evolution-data-server
+    evolution-data-server-gtk4
     folks
     geoclue2
     geocode-glib_2
-    granite
-    gtk3
-    libchamplain_libsoup3
+    glib
+    granite7
+    gtk4
+    libadwaita
     libgee
-    libhandy
     libical
-    libportal-gtk3
+    libportal-gtk4
+    libshumate
   ];
 
   passthru = {
