From: "Wei Tang" <accounts@that.world>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Change package name to only use _pulse prefix
Date: Thu, 02 Mar 2017 06:28:44 +0000
Message-ID: <23382.patch.7c53678ea218@nixpkgs.nixlore.dev>
In-Reply-To: <23382@nixpkgs.nixlore.dev>
References: <23382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23382/commits/7c53678ea218ed56eeb17d6ba606c3bfcd3d007f
X-GitHub-Login: sorpaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index cc1dd91c24fd..e4fd484c71e5 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -59,11 +59,12 @@ xfce_self = rec { # the lines are very long but it seems better than the even-od
   ristretto       = callPackage ./applications/ristretto.nix { };
   terminal        = xfce4terminal; # it has changed its name
   xfce4mixer      = callPackage ./applications/xfce4-mixer.nix { };
+  xfce4mixer_pulse = callPackage ./applications/xfce4-mixer.nix { pulseaudioSupport = true; };
   xfce4notifyd    = callPackage ./applications/xfce4-notifyd.nix { };
   xfce4taskmanager= callPackage ./applications/xfce4-taskmanager.nix { };
   xfce4terminal   = callPackage ./applications/terminal.nix { };
   xfce4-screenshooter = callPackage ./applications/xfce4-screenshooter.nix { };
-  xfce4volumed_gst = callPackage ./applications/xfce4-volumed.nix { };
+  xfce4volumed    = callPackage ./applications/xfce4-volumed.nix { };
   xfce4volumed_pulse = callPackage ./applications/xfce4-volumed-pulse.nix { };
 
   #### ART                  from "mirror://xfce/src/art/${p_name}/${ver_maj}/${name}.tar.bz2"
