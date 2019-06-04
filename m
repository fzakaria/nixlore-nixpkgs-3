From: "guserav" <erik.zeiske@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python37Packages.py3status: Fix reference to file
Date: Tue, 04 Jun 2019 03:42:06 +0000
Message-ID: <62645.patch.93b3d2caf953@nixpkgs.nixlore.dev>
In-Reply-To: <62645@nixpkgs.nixlore.dev>
References: <62645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62645/commits/93b3d2caf953327178ef27407c608355eafd1156
X-GitHub-Login: guserav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [commit](https://github.com/ultrabug/py3status/commit/1cf927a81351918125de1ec565d8025372ee345e#diff-2210fb6908bd366a820146751f2d00efR719)
changed the usage of '' to "" for file. This results in the current
state to a missed replace and therefor py3status crashes with the error
py3status: setup error (FileNotFoundError) parse_config.py line 722
---
 pkgs/development/python-modules/py3status/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/py3status/default.nix b/pkgs/development/python-modules/py3status/default.nix
index 8cca405f7bfd..2c376251514e 100644
--- a/pkgs/development/python-modules/py3status/default.nix
+++ b/pkgs/development/python-modules/py3status/default.nix
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ pytz requests tzlocal i3ipc pydbus pygobject3 pyserial ];
   buildInputs = [ file ];
   prePatch = ''
-    sed -i -e "s|'file|'${file}/bin/file|" py3status/parse_config.py
+    sed -i -e "s|\"file|\"${file}/bin/file|" py3status/parse_config.py
     sed -i -e "s|\[\"acpi\"|\[\"${acpi}/bin/acpi\"|" py3status/modules/battery_level.py
     sed -i -e "s|notify-send|${libnotify}/bin/notify-send|" py3status/modules/battery_level.py
     sed -i -e "s|/usr/bin/whoami|${coreutils}/bin/whoami|" py3status/modules/external_script.py
