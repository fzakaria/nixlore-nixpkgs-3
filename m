From: "guserav" <erik.zeiske@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python37Packages.py3status: Fix prePatch replaces
Date: Tue, 04 Jun 2019 03:42:07 +0000
Message-ID: <62645.patch.75cdf44c41b6@nixpkgs.nixlore.dev>
In-Reply-To: <62645@nixpkgs.nixlore.dev>
References: <62645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62645/commits/75cdf44c41b6fd710e77be881b129ef7b35e8b28
X-GitHub-Login: guserav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since [commit](https://github.com/ultrabug/py3status/commit/24f03ce9bd50e3c8359337e9a3f7a91baea5d676)
py3status uses "" instead of '' thus the sed commands where doing
nothing.

Couldn't find i3-nagbar in the current code revision so I am leaving it
unchanged.
---
 pkgs/development/python-modules/py3status/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/py3status/default.nix b/pkgs/development/python-modules/py3status/default.nix
index 2c376251514e..109ed58eb674 100644
--- a/pkgs/development/python-modules/py3status/default.nix
+++ b/pkgs/development/python-modules/py3status/default.nix
@@ -38,12 +38,12 @@ buildPythonPackage rec {
     sed -i -e "s|\[\"acpi\"|\[\"${acpi}/bin/acpi\"|" py3status/modules/battery_level.py
     sed -i -e "s|notify-send|${libnotify}/bin/notify-send|" py3status/modules/battery_level.py
     sed -i -e "s|/usr/bin/whoami|${coreutils}/bin/whoami|" py3status/modules/external_script.py
-    sed -i -e "s|'amixer|'${alsaUtils}/bin/amixer|" py3status/modules/volume_status.py
+    sed -i -e "s|\"amixer|\"${alsaUtils}/bin/amixer|" py3status/modules/volume_status.py
     sed -i -e "s|'i3-nagbar|'${i3}/bin/i3-nagbar|" py3status/modules/pomodoro.py
-    sed -i -e "s|'free|'${procps}/bin/free|" py3status/modules/sysdata.py
-    sed -i -e "s|'sensors|'${lm_sensors}/bin/sensors|" py3status/modules/sysdata.py
-    sed -i -e "s|'setxkbmap|'${xorg.setxkbmap}/bin/setxkbmap|" py3status/modules/keyboard_layout.py
-    sed -i -e "s|'xset|'${xorg.xset}/bin/xset|" py3status/modules/keyboard_layout.py
+    sed -i -e "s|\"free|\"${procps}/bin/free|" py3status/modules/sysdata.py
+    sed -i -e "s|\"sensors|\"${lm_sensors}/bin/sensors|" py3status/modules/sysdata.py
+    sed -i -e "s|\"setxkbmap|\"${xorg.setxkbmap}/bin/setxkbmap|" py3status/modules/keyboard_layout.py
+    sed -i -e "s|\"xset|\"${xorg.xset}/bin/xset|" py3status/modules/keyboard_layout.py
   '';
 
   meta = with stdenv.lib; {
