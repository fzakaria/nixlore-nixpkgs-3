From: "Jon Banafato" <jon@jonafato.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions.battery-status: mark as not broken
Date: Mon, 22 Apr 2019 00:51:33 +0000
Message-ID: <59996.patch.ec6c59bc7768@nixpkgs.nixlore.dev>
In-Reply-To: <59996@nixpkgs.nixlore.dev>
References: <59996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59996/commits/ec6c59bc7768863d36459c317f39a98c06b3a159
X-GitHub-Login: jonafato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This extension does not declare support for GNOME 3.32 (or any other
recent version), but it does work. I've opened an [upstream pull
request] to address this. Additionally, add `meta.platforms` and update
the homepage and GitHub owner to reflect the user that `milliburn`
redirects to.

[upstream pull request]: https://github.com/roberth-k/gnome-shell-extension-battery_status/pull/18
---
 .../gnome-3/extensions/battery-status/default.nix  | 12 ++++++++----
 .../extensions/battery-status/fix-versions.patch   | 14 ++++++++++++++
 2 files changed, 22 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/desktops/gnome-3/extensions/battery-status/fix-versions.patch

diff --git a/pkgs/desktops/gnome-3/extensions/battery-status/default.nix b/pkgs/desktops/gnome-3/extensions/battery-status/default.nix
index afedd5f98e1a..38e2416ae486 100644
--- a/pkgs/desktops/gnome-3/extensions/battery-status/default.nix
+++ b/pkgs/desktops/gnome-3/extensions/battery-status/default.nix
@@ -1,16 +1,20 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, gnome3 }:
 
 stdenv.mkDerivation rec {
   name = "gnome-shell-extension-battery-status-${version}";
   version = "6";
 
   src = fetchFromGitHub {
-    owner = "milliburn";
+    owner = "roberth-k";
     repo = "gnome-shell-extension-battery_status";
     rev = "v${version}";
     sha256 = "1w83h863mzffjnmk322xq90qf3y9dzay1w9yw5r0qnbsq1ljl8p4";
   };
 
+  patches = [
+    ./fix-versions.patch
+  ];
+
   uuid = "battery_status@milliburn.github.com";
 
   installPhase = ''
@@ -21,8 +25,8 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "Configurable lightweight battery charge indicator and autohider";
     license = licenses.gpl2;
-    broken = true; # not compatable with latest GNOME
     maintainers = with maintainers; [ jonafato ];
-    homepage = https://github.com/milliburn/gnome-shell-extension-battery_status;
+    platforms = gnome3.gnome-shell.meta.platforms;
+    homepage = https://github.com/roberth-k/gnome-shell-extension-battery_status;
   };
 }
diff --git a/pkgs/desktops/gnome-3/extensions/battery-status/fix-versions.patch b/pkgs/desktops/gnome-3/extensions/battery-status/fix-versions.patch
new file mode 100644
index 000000000000..f7e8437c46dd
--- /dev/null
+++ b/pkgs/desktops/gnome-3/extensions/battery-status/fix-versions.patch
@@ -0,0 +1,14 @@
+diff --git a/battery_status@milliburn.github.com/metadata.json b/battery_status@milliburn.github.com/metadata.json
+index 6484e0a..6d95f87 100644
+--- a/battery_status@milliburn.github.com/metadata.json
++++ b/battery_status@milliburn.github.com/metadata.json
+@@ -1,7 +1,7 @@
+ {
+-  "version": 6,
++  "version": 8,
+   "shell-version": [
+-    "3.10", "3.12", "3.14"
++    "3.10", "3.12", "3.14", "3.16", "3.18", "3.20", "3.28", "3.30", "3.32"
+   ],
+   "settings-schema": "org.gnome.shell.extensions.battery_status",
+   "original-author": "roberth@winter-weht.net",
