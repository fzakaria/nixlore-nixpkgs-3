From: "Simon Vandel Sillesen" <simon.vandel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kodiPlugins.pvr-hts: fix load
Date: Thu, 26 May 2016 17:26:50 +0000
Message-ID: <15726.patch.1090839df165@nixpkgs.nixlore.dev>
In-Reply-To: <15726@nixpkgs.nixlore.dev>
References: <15726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15726/commits/1090839df165d1a84421d9dccef8ea3bf3409a83
X-GitHub-Login: simonvandel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/plugins.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/kodi/plugins.nix b/pkgs/applications/video/kodi/plugins.nix
index bb826011e25d..f179325e0a22 100644
--- a/pkgs/applications/video/kodi/plugins.nix
+++ b/pkgs/applications/video/kodi/plugins.nix
@@ -245,7 +245,7 @@ in
     # them. Symlinking .so, as setting LD_LIBRARY_PATH is of no use
     installPhase = ''
       make install
-      ln -s $out/lib/kodi/addons/pvr.hts/pvr.hts.so* $out/share/kodi/addons/pvr.hts
+      ln -s $out/lib/addons/pvr.hts/pvr.hts.so* $out/share/kodi/addons/pvr.hts
     '';
   };
 
