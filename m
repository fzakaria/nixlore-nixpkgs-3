From: =?utf-8?q?Robert_Sch=C3=BCtz?= <robert.schuetz@stud.uni-heidelberg.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.py3status: 3.0 -> 3.5
Date: Thu, 29 Jun 2017 12:05:15 +0000
Message-ID: <26965.patch.6220d91564a4@nixpkgs.nixlore.dev>
In-Reply-To: <26965@nixpkgs.nixlore.dev>
References: <26965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26965/commits/6220d91564a4cf395d62f6f6e3dd9095fda0ee03
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0a8c9d7fcf7f..ab3278f0d9df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9217,15 +9217,16 @@ in {
   };
 
   py3status = buildPythonPackage rec {
-    version = "3.0";
+    version = "3.5";
     name = "py3status-${version}";
     src = pkgs.fetchFromGitHub {
       owner = "ultrabug";
       repo = "py3status";
       rev = version;
-      sha256 = "1mnl0rfbnimcpp7q9hva0x9jfa58j4nc27r9kvaii8869kzssw48";
+      sha256 = "1fapcq2yqc4kc2nlvg3cpypy3fiykphzjp52yjjfr2wrvr0wjyxz";
     };
-    propagatedBuildInputs = with self; [ requests ];
+    propagatedBuildInputs = with self; [ requests dbus-python pkgs.file ];
+    doCheck = false;
     prePatch = ''
       sed -i -e "s|\[\"acpi\"|\[\"${pkgs.acpi}/bin/acpi\"|" py3status/modules/battery_level.py
       sed -i -e "s|notify-send|${pkgs.libnotify}/bin/notify-send|" py3status/modules/battery_level.py
@@ -9236,6 +9237,9 @@ in {
       sed -i -e "s|'sensors|'${pkgs.lm_sensors}/bin/sensors|" py3status/modules/sysdata.py
       sed -i -e "s|'setxkbmap|'${pkgs.xorg.setxkbmap}/bin/setxkbmap|" py3status/modules/keyboard_layout.py
       sed -i -e "s|'xset|'${pkgs.xorg.xset}/bin/xset|" py3status/modules/keyboard_layout.py
+      sed -i -e "s|/usr/bin/audacious|${pkgs.audacious}/bin/audacious|" py3status/modules/player_control.py
+      sed -i -e "s|/usr/bin/amixer|${pkgs.alsaUtils}/bin/amixer|" py3status/modules/player_control.py
+      sed -i -e "s|'iw|'${pkgs.iw}/bin/iw|" py3status/modules/wifi.py
     '';
     meta = {
       maintainers = with maintainers; [ garbas ];
