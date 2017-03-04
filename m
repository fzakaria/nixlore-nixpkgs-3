From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/plasma5: no need to set gstreamer plugin path
Date: Sat, 04 Mar 2017 22:37:13 +0000
Message-ID: <23504.patch.edd43351cfa8@nixpkgs.nixlore.dev>
In-Reply-To: <23504@nixpkgs.nixlore.dev>
References: <23504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23504/commits/edd43351cfa861a5e641a4c25666bbd3bc181f67
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/x11/desktop-managers/plasma5.nix  | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 15ffd330e72c..4afd8a58d643 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -181,16 +181,6 @@ in
       };
 
       environment.variables = {
-        GST_PLUGIN_SYSTEM_PATH_1_0 =
-          builtins.map (pkg: getLib pkg + "/lib/gstreamer-1.0")
-            (with pkgs.gst_all_1; [
-              gstreamer
-              gst-plugins-base
-              gst-plugins-good
-              gst-plugins-ugly
-              gst-plugins-bad
-              gst-libav # for mp3 playback
-            ]);
         # Enable GTK applications to load SVG icons
         GDK_PIXBUF_MODULE_FILE = "${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache";
       };
