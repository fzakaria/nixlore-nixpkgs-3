From: "Jakob Klepp" <jakob@truh.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wpa_supplicant_gui: fix icon resizing
Date: Sat, 29 Apr 2017 11:54:34 +0000
Message-ID: <25325.patch.346a32b8ffaa@nixpkgs.nixlore.dev>
In-Reply-To: <25325@nixpkgs.nixlore.dev>
References: <25325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25325/commits/346a32b8ffaae79a136f018baceaf9e529279194
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/wpa_supplicant/remove_inkscape.patch           | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/wpa_supplicant/remove_inkscape.patch b/pkgs/os-specific/linux/wpa_supplicant/remove_inkscape.patch
index 1bdb164e24f5..ca83dedb7020 100644
--- a/pkgs/os-specific/linux/wpa_supplicant/remove_inkscape.patch
+++ b/pkgs/os-specific/linux/wpa_supplicant/remove_inkscape.patch
@@ -12,7 +12,7 @@ index 709514c..9a5fa94 100644
 --- a/icons/Makefile
 +++ b/icons/Makefile
 @@ -9,10 +9,9 @@ all: $(ICONS)
- 
+
  %.png:
  	mkdir -p hicolor/$(word 1, $(subst /, ,$(@)))/apps/
 -	inkscape $(subst .png,.svg, $(word 2, $(subst /, , $(@)))) --without-gui \
@@ -20,11 +20,10 @@ index 709514c..9a5fa94 100644
 -	        --export-height=$(word 2, $(subst x, , $(subst /, , $(@)))) \
 -		--export-png=hicolor/$(word 1, $(subst /, ,$(@)))/apps/$(word 2, $(subst /, , $@))
 +	convert $(subst .png,.svg, $(word 2, $(subst /, , $(@)))) \
-+		-size $(word 1, $(subst x, , $(@)))x$(word 2, $(subst x, , $(subst /, , $(@)))) \
++		-resize $(word 1, $(subst x, , $(@)))x$(word 2, $(subst x, , $(subst /, , $(@)))) \
 +		hicolor/$(word 1, $(subst /, ,$(@)))/apps/$(word 2, $(subst /, , $@))
- 
+
  %.xpm:
  	mkdir -p pixmaps/
--- 
+--
 2.10.1
-
