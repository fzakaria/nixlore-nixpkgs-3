From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] regextester: review feedback, just use top-level glib
Date: Tue, 30 Oct 2018 00:21:34 +0000
Message-ID: <49431.patch.7cbf1e764816@nixpkgs.nixlore.dev>
In-Reply-To: <49431@nixpkgs.nixlore.dev>
References: <49431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49431/commits/7cbf1e7648165f96c3d88d6a01de2d0de0a8ac5b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/regextester/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/regextester/default.nix b/pkgs/applications/misc/regextester/default.nix
index fd8b5a7715dc..3fbf3a955fb5 100644
--- a/pkgs/applications/misc/regextester/default.nix
+++ b/pkgs/applications/misc/regextester/default.nix
@@ -3,8 +3,9 @@
 , gettext
 , libxml2
 , pkgconfig
-, gtk3
+, glib
 , granite
+, gtk3
 , gnome3
 , meson
 , ninja
@@ -35,10 +36,10 @@ stdenv.mkDerivation rec {
     wrapGAppsHook
   ];
   buildInputs = [
-    gtk3
+    glib
     granite
+    gtk3
     gnome3.defaultIconTheme
-    gnome3.glib
     gnome3.libgee
     gsettings-desktop-schemas
   ];
