From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] gnome3.cheese: fix missing vp8enc preset
Date: Sat, 02 Dec 2017 04:25:01 +0000
Message-ID: <32246.patch.cc4d5520fb78@nixpkgs.nixlore.dev>
In-Reply-To: <32246@nixpkgs.nixlore.dev>
References: <32246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32246/commits/cc4d5520fb78a13311d9c4ead8cb342cdd12ba67
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #11634
---
 pkgs/desktops/gnome-3/apps/cheese/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome-3/apps/cheese/default.nix b/pkgs/desktops/gnome-3/apps/cheese/default.nix
index 466456b050fa..63e13debd477 100644
--- a/pkgs/desktops/gnome-3/apps/cheese/default.nix
+++ b/pkgs/desktops/gnome-3/apps/cheese/default.nix
@@ -28,6 +28,8 @@ stdenv.mkDerivation rec {
     gappsWrapperArgs+=(
       # Effects
       --prefix XDG_DATA_DIRS : "${gnome-video-effects}/share"
+      # vp8enc preset
+      --prefix GST_PRESET_PATH : "${gst_all_1.gst-plugins-good}/share/gstreamer-1.0/presets"
     )
   '';
 
