From: "guserav" <erik.zeiske@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python37Packages.py3status: Use makeWrapper
Date: Tue, 04 Jun 2019 03:42:08 +0000
Message-ID: <62645.patch.004feb2880bf@nixpkgs.nixlore.dev>
In-Reply-To: <62645@nixpkgs.nixlore.dev>
References: <62645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62645/commits/004feb2880bfc48cabcc7516bb021eb67fedbacd
X-GitHub-Login: guserav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of trying to change the code files (they can change) invoke
py3status with a changed PATH. This should be more resistant to code
changes.

Problems like py3status changes the tools it used still persist.

It turns out that e.g. whoami is not used any more. Therefor it got
dropped here.

Co-authored-by: Daniel Schaefer <git@danielschaefer.me>
---
 .../python-modules/py3status/default.nix      | 22 ++++++++-----------
 1 file changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/py3status/default.nix b/pkgs/development/python-modules/py3status/default.nix
index 109ed58eb674..9dc81f9f43ac 100644
--- a/pkgs/development/python-modules/py3status/default.nix
+++ b/pkgs/development/python-modules/py3status/default.nix
@@ -9,6 +9,7 @@
 , pydbus
 , pygobject3
 , pyserial
+, makeWrapper
 
 , file
 , acpi
@@ -20,7 +21,9 @@
 , libnotify
 , xorg
 }:
-
+let
+  moduleDeps = [ file acpi alsaUtils coreutils lm_sensors xorg.setxkbmap xorg.xset ];
+in
 buildPythonPackage rec {
   pname = "py3status";
   version = "3.18";
@@ -32,18 +35,11 @@ buildPythonPackage rec {
 
   doCheck = false;
   propagatedBuildInputs = [ pytz requests tzlocal i3ipc pydbus pygobject3 pyserial ];
-  buildInputs = [ file ];
-  prePatch = ''
-    sed -i -e "s|\"file|\"${file}/bin/file|" py3status/parse_config.py
-    sed -i -e "s|\[\"acpi\"|\[\"${acpi}/bin/acpi\"|" py3status/modules/battery_level.py
-    sed -i -e "s|notify-send|${libnotify}/bin/notify-send|" py3status/modules/battery_level.py
-    sed -i -e "s|/usr/bin/whoami|${coreutils}/bin/whoami|" py3status/modules/external_script.py
-    sed -i -e "s|\"amixer|\"${alsaUtils}/bin/amixer|" py3status/modules/volume_status.py
-    sed -i -e "s|'i3-nagbar|'${i3}/bin/i3-nagbar|" py3status/modules/pomodoro.py
-    sed -i -e "s|\"free|\"${procps}/bin/free|" py3status/modules/sysdata.py
-    sed -i -e "s|\"sensors|\"${lm_sensors}/bin/sensors|" py3status/modules/sysdata.py
-    sed -i -e "s|\"setxkbmap|\"${xorg.setxkbmap}/bin/setxkbmap|" py3status/modules/keyboard_layout.py
-    sed -i -e "s|\"xset|\"${xorg.xset}/bin/xset|" py3status/modules/keyboard_layout.py
+  nativeBuildInputs = [ makeWrapper ];
+
+  postFixup = ''
+    wrapProgram $out/bin/py3status --prefix PATH : "${stdenv.lib.makeBinPath moduleDeps}"
+    wrapProgram $out/bin/py3-cmd --prefix PATH : "${stdenv.lib.makeBinPath moduleDeps}"
   '';
 
   meta = with stdenv.lib; {
