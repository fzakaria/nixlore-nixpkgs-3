From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/35] Automatically update Gnome packages
Date: Tue, 29 Mar 2016 08:33:34 +0000
Message-ID: <14290.patch.4814bea1ffe1@nixpkgs.nixlore.dev>
In-Reply-To: <14290@nixpkgs.nixlore.dev>
References: <14290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14290/commits/4814bea1ffe113e4659f24abe43645ad76b5a564
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was done by running:

$ ./maintainers/scripts/gnome.sh pkgs/desktops/gnome-3/3.20 update-all 3.20
---
 pkgs/desktops/gnome-3/3.20/apps/bijiben/src.nix             | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/cheese/src.nix              | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/evolution/src.nix           | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/file-roller/src.nix         | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/gedit/src.nix               | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/glade/src.nix               | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/gnome-boxes/src.nix         | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/gnome-calendar/src.nix      | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/gnome-characters/src.nix    | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/gnome-clocks/src.nix        | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/gnome-documents/src.nix     | 6 +++---
 .../gnome-3/3.20/apps/gnome-getting-started-docs/src.nix    | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/gnome-logs/src.nix          | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/gnome-maps/src.nix          | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/gnome-music/src.nix         | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/gnome-photos/src.nix        | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/gnome-weather/src.nix       | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/polari/src.nix              | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/seahorse/src.nix            | 6 +++---
 pkgs/desktops/gnome-3/3.20/apps/vinagre/src.nix             | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/adwaita-icon-theme/src.nix  | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/baobab/src.nix              | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/dconf-editor/src.nix        | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/eog/src.nix                 | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/epiphany/src.nix            | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/evince/src.nix              | 6 +++---
 .../gnome-3/3.20/core/evolution-data-server/src.nix         | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gcr/src.nix                 | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/geocode-glib/src.nix        | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gnome-backgrounds/src.nix   | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gnome-calculator/src.nix    | 6 +++---
 .../desktops/gnome-3/3.20/core/gnome-control-center/src.nix | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gnome-desktop/src.nix       | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gnome-dictionary/src.nix    | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gnome-disk-utility/src.nix  | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gnome-keyring/src.nix       | 6 +++---
 .../gnome-3/3.20/core/gnome-online-accounts/src.nix         | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gnome-session/src.nix       | 6 +++---
 .../gnome-3/3.20/core/gnome-settings-daemon/src.nix         | 6 +++---
 .../gnome-3/3.20/core/gnome-shell-extensions/src.nix        | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gnome-shell/src.nix         | 6 +++---
 .../desktops/gnome-3/3.20/core/gnome-system-monitor/src.nix | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gnome-terminal/src.nix      | 6 +++---
 .../gnome-3/3.20/core/gnome-themes-standard/src.nix         | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gnome-user-docs/src.nix     | 6 +++---
 .../gnome-3/3.20/core/gsettings-desktop-schemas/src.nix     | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/gtksourceview/src.nix       | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/libgweather/src.nix         | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/mutter/src.nix              | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/nautilus/src.nix            | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/totem/src.nix               | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/vino/src.nix                | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/yelp-xsl/src.nix            | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/yelp/src.nix                | 6 +++---
 pkgs/desktops/gnome-3/3.20/core/zenity/src.nix              | 6 +++---
 pkgs/desktops/gnome-3/3.20/devtools/anjuta/src.nix          | 6 +++---
 pkgs/desktops/gnome-3/3.20/devtools/devhelp/src.nix         | 6 +++---
 pkgs/desktops/gnome-3/3.20/devtools/gdl/src.nix             | 6 +++---
 .../desktops/gnome-3/3.20/devtools/gnome-devel-docs/src.nix | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/aisleriot/src.nix          | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/five-or-more/src.nix       | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/four-in-a-row/src.nix      | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/gnome-chess/src.nix        | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/gnome-klotski/src.nix      | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/gnome-mahjongg/src.nix     | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/gnome-mines/src.nix        | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/gnome-nibbles/src.nix      | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/gnome-robots/src.nix       | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/gnome-sudoku/src.nix       | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/gnome-taquin/src.nix       | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/gnome-tetravex/src.nix     | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/iagno/src.nix              | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/lightsoff/src.nix          | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/quadrapassel/src.nix       | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/swell-foop/src.nix         | 6 +++---
 pkgs/desktops/gnome-3/3.20/games/tali/src.nix               | 6 +++---
 pkgs/desktops/gnome-3/3.20/misc/gitg/src.nix                | 6 +++---
 pkgs/desktops/gnome-3/3.20/misc/gnome-tweak-tool/src.nix    | 6 +++---
 78 files changed, 234 insertions(+), 234 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.20/apps/bijiben/src.nix b/pkgs/desktops/gnome-3/3.20/apps/bijiben/src.nix
index 7c30c037d8c0..87dab212f023 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/bijiben/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/bijiben/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "bijiben-3.18.2";
+  name = "bijiben-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/bijiben/3.18/bijiben-3.18.2.tar.xz;
-    sha256 = "45fed3242ba092138760b99e725f0a4d3c8d749ef37c607d43c8f010e11a645d";
+    url = mirror://gnome/sources/bijiben/3.20/bijiben-3.20.0.tar.xz;
+    sha256 = "1fff4eeebe1332a4fad9973132c041f1dbc0e8ab8820e4afff6b42dcc51957f1";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/cheese/src.nix b/pkgs/desktops/gnome-3/3.20/apps/cheese/src.nix
index 588ccb4e4fb4..19af718e7435 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/cheese/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/cheese/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "cheese-3.18.1";
+  name = "cheese-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/cheese/3.18/cheese-3.18.1.tar.xz;
-    sha256 = "fc9d8798b1f0c6b35731f063869a32c6910bab6d0386b9ea36386ebda0d57177";
+    url = mirror://gnome/sources/cheese/3.20/cheese-3.20.0.tar.xz;
+    sha256 = "41e2b16f0ad9bbc0f81b082fb42dc7978e52306be486637eaacb8d8f5a80caac";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/evolution/src.nix b/pkgs/desktops/gnome-3/3.20/apps/evolution/src.nix
index 81bbd443e967..75463687267e 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/evolution/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/evolution/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "evolution-3.18.4";
+  name = "evolution-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/evolution/3.18/evolution-3.18.4.tar.xz;
-    sha256 = "8161a0ebc77e61904dfaca9745595fefbf84d834a07ee1132d1f8d030dabfefb";
+    url = mirror://gnome/sources/evolution/3.20/evolution-3.20.0.tar.xz;
+    sha256 = "6bd0cc0c077363a29026a5194062d981d0b0aa9ffea9e7ffcec1f1fdbe9b502e";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/file-roller/src.nix b/pkgs/desktops/gnome-3/3.20/apps/file-roller/src.nix
index 3e166f996e91..4f27c00aa89d 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/file-roller/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/file-roller/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "file-roller-3.16.4";
+  name = "file-roller-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/file-roller/3.16/file-roller-3.16.4.tar.xz;
-    sha256 = "5455980b2c9c7eb063d2d65560ae7ab2e7f01b208ea3947e151680231c7a4185";
+    url = mirror://gnome/sources/file-roller/3.20/file-roller-3.20.0.tar.xz;
+    sha256 = "185a99b2fc6bcfa21988af36c70def4c519931443015accff40db6ef3f4aa5a8";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gedit/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gedit/src.nix
index 167acabee917..470a4cfa8ffa 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gedit/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gedit/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gedit-3.18.3";
+  name = "gedit-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gedit/3.18/gedit-3.18.3.tar.xz;
-    sha256 = "6762ac0d793b0f754a2da5f88739d04fa39daa7491c5c46401d24bcef76c32e7";
+    url = mirror://gnome/sources/gedit/3.20/gedit-3.20.0.tar.xz;
+    sha256 = "4013dedd2b58ce215ed40b028a1223df5b5fc44571388c008f31f77379a77bb2";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/glade/src.nix b/pkgs/desktops/gnome-3/3.20/apps/glade/src.nix
index aaa913babea4..d32dbd94d059 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/glade/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/glade/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "glade-3.18.3";
+  name = "glade-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/glade/3.18/glade-3.18.3.tar.xz;
-    sha256 = "ecdbce46e7fbfecd463be840b94fbf54d83723b3ebe075414cfd225ddab66452";
+    url = mirror://gnome/sources/glade/3.20/glade-3.20.0.tar.xz;
+    sha256 = "82d96dca5dec40ee34e2f41d49c13b4ea50da8f32a3a49ca2da802ff14dc18fe";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-boxes/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-boxes/src.nix
index cd43d87f826b..527b7f1837d7 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-boxes/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-boxes/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-boxes-3.18.1";
+  name = "gnome-boxes-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-boxes/3.18/gnome-boxes-3.18.1.tar.xz;
-    sha256 = "0235d7f76cf3faa3889b302c743d608759e84506657ed4e374592c39f768fb2b";
+    url = mirror://gnome/sources/gnome-boxes/3.20/gnome-boxes-3.20.0.tar.xz;
+    sha256 = "fd9a72c39e2ab0cae39385830270dc88b5254667a4b95ac7ccf322a55b4677fb";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-calendar/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-calendar/src.nix
index b8a7f5a47619..a5fa7adc36d5 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-calendar/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-calendar/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-calendar-3.18.2.1";
+  name = "gnome-calendar-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-calendar/3.18/gnome-calendar-3.18.2.1.tar.xz;
-    sha256 = "eedd9b10da837db6e7dc02794a942e9a98b3cdaa975b0d46226aa0cdaf88c0f6";
+    url = mirror://gnome/sources/gnome-calendar/3.20/gnome-calendar-3.20.0.tar.xz;
+    sha256 = "a6466cd22d65f4a890a82c4d351c16a51c9471380d5ee2c5601dc56f9121ec60";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-characters/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-characters/src.nix
index 95874e7cfece..f4cf4d3e294d 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-characters/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-characters/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-characters-3.18.1";
+  name = "gnome-characters-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-characters/3.18/gnome-characters-3.18.1.tar.xz;
-    sha256 = "161839bb6c1ffca78b6c11b8d4f3f32b8263705911df0aed3268672c050b9bac";
+    url = mirror://gnome/sources/gnome-characters/3.20/gnome-characters-3.20.0.tar.xz;
+    sha256 = "a80dd3e7247aa8a8343fee8b06d4d04561b9ebf5eb41d68ab38ed758afc55b87";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-clocks/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-clocks/src.nix
index 9f0be0ede985..24c733f1498f 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-clocks/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-clocks/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-clocks-3.18.0";
+  name = "gnome-clocks-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-clocks/3.18/gnome-clocks-3.18.0.tar.xz;
-    sha256 = "ca0818ec89e3539201da6b5388365e3d66df815198beccc90e2be44c7822baa0";
+    url = mirror://gnome/sources/gnome-clocks/3.20/gnome-clocks-3.20.0.tar.xz;
+    sha256 = "e7a6da2ba3778fcfd77a6734f960319035370b942a3358089b7e712055e1bb17";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-documents/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-documents/src.nix
index 8e2b3d0645d3..db5d2c610c99 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-documents/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-documents/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-documents-3.18.2";
+  name = "gnome-documents-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-documents/3.18/gnome-documents-3.18.2.tar.xz;
-    sha256 = "850ddaf3366549bbe0696c2ec3a36faf16438b387b8e9cb7812c7d5266a74cd4";
+    url = mirror://gnome/sources/gnome-documents/3.20/gnome-documents-3.20.0.tar.xz;
+    sha256 = "a5fa496c5e80eccb8d2e5bba7f4d7dc4cc6c9f53d5bc028402428771be1237d2";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-getting-started-docs/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-getting-started-docs/src.nix
index 83abd9504b93..2550b1a46b4d 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-getting-started-docs/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-getting-started-docs/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-getting-started-docs-3.18.2";
+  name = "gnome-getting-started-docs-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-getting-started-docs/3.18/gnome-getting-started-docs-3.18.2.tar.xz;
-    sha256 = "5f4a39d51aba3669d84ce2cb06619a09a92103f58d4bc6728db448398b1f308b";
+    url = mirror://gnome/sources/gnome-getting-started-docs/3.20/gnome-getting-started-docs-3.20.0.tar.xz;
+    sha256 = "0dc3a69d646c3ee3c6ef1a34dbc7f469d66275bd20215071fd495ae5900fcfdc";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-logs/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-logs/src.nix
index 754a49651843..d7558506b96c 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-logs/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-logs/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-logs-3.18.1";
+  name = "gnome-logs-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-logs/3.18/gnome-logs-3.18.1.tar.xz;
-    sha256 = "3ccbd74e61af13b9ab4f8a45df9c0ff84b7c06a7baccf2150601a82b6dd662dc";
+    url = mirror://gnome/sources/gnome-logs/3.20/gnome-logs-3.20.0.tar.xz;
+    sha256 = "3f8856b84ac07720b71786056902f5d4040ccfa884f510677fbe953e681f3843";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-maps/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-maps/src.nix
index d0373e037b8d..57b26cdbc893 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-maps/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-maps/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-maps-3.18.2";
+  name = "gnome-maps-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-maps/3.18/gnome-maps-3.18.2.tar.xz;
-    sha256 = "693ff1559252eabe5d8c9c7354333b5aa1996e870936456d15706a0e0bac9278";
+    url = mirror://gnome/sources/gnome-maps/3.20/gnome-maps-3.20.0.tar.xz;
+    sha256 = "91827901fd7f88db99b3a0d8d45a8a0161568f5ebf48cd2ccead7735242d592e";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-music/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-music/src.nix
index f52e5c38de85..dc14d9869354 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-music/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-music/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-music-3.18.2";
+  name = "gnome-music-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-music/3.18/gnome-music-3.18.2.tar.xz;
-    sha256 = "81b6ae8b4193774a1dc05e77c59ad8ff5e7debc0aea30ce2ecd13b2ceda10bff";
+    url = mirror://gnome/sources/gnome-music/3.20/gnome-music-3.20.0.tar.xz;
+    sha256 = "f68359104d9d001dc9d7942d4082a2cfffa42f90834b29a87781a521473f6e63";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-photos/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-photos/src.nix
index 28b2ada45bae..5d15ca885252 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-photos/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-photos/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-photos-3.18.2";
+  name = "gnome-photos-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-photos/3.18/gnome-photos-3.18.2.tar.xz;
-    sha256 = "7f6169c663b7a0e1b971d5af4def3d9a633e16a24e7d2c593b51be0053f9a0d8";
+    url = mirror://gnome/sources/gnome-photos/3.20/gnome-photos-3.20.0.tar.xz;
+    sha256 = "2b026a34bf29e7e020e9dbfac39aaeabaad94bf03d9cc786dadd711048f945ae";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/gnome-weather/src.nix b/pkgs/desktops/gnome-3/3.20/apps/gnome-weather/src.nix
index 6062444fa048..b406ef28ec81 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/gnome-weather/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/gnome-weather/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-weather-3.18.1";
+  name = "gnome-weather-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-weather/3.18/gnome-weather-3.18.1.tar.xz;
-    sha256 = "d0cbe0ee6e9f9332e30836d72c9a462ecc908a97402943c33cd6e61d08323fdf";
+    url = mirror://gnome/sources/gnome-weather/3.20/gnome-weather-3.20.0.tar.xz;
+    sha256 = "3d56c59715656c9031b42f4803ee22776a954cd0587f465590ea0f43cec5b46a";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/polari/src.nix b/pkgs/desktops/gnome-3/3.20/apps/polari/src.nix
index acb570c0a14c..0a9523bda629 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/polari/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/polari/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "polari-3.18.1";
+  name = "polari-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/polari/3.18/polari-3.18.1.tar.xz;
-    sha256 = "554a089b1edf88d49408ecf6ce79ad6f7114ecf557753c8f39a9af153a76843a";
+    url = mirror://gnome/sources/polari/3.20/polari-3.20.0.tar.xz;
+    sha256 = "519402e5a7e7aa684d364523bf16357be748c4d0a08b1297e2dee379b8da440a";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/seahorse/src.nix b/pkgs/desktops/gnome-3/3.20/apps/seahorse/src.nix
index 05c8a9c474c4..0ae195a0a7ba 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/seahorse/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/seahorse/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "seahorse-3.18.0";
+  name = "seahorse-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/seahorse/3.18/seahorse-3.18.0.tar.xz;
-    sha256 = "530c889a01c4cad25df4c9ab58ab95d24747875789bc6116bef529d60fc1b667";
+    url = mirror://gnome/sources/seahorse/3.20/seahorse-3.20.0.tar.xz;
+    sha256 = "e2b07461ed54a8333e5628e9b8e517ec2b731068377bf376570aad998274c6df";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/apps/vinagre/src.nix b/pkgs/desktops/gnome-3/3.20/apps/vinagre/src.nix
index 27e5792ea427..6c5b7b2b42f1 100644
--- a/pkgs/desktops/gnome-3/3.20/apps/vinagre/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/apps/vinagre/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "vinagre-3.18.2";
+  name = "vinagre-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/vinagre/3.18/vinagre-3.18.2.tar.xz;
-    sha256 = "65b81299de0b75a9433e5654d5314f347895d5efb7acd3b111e5e8c03f48fbc4";
+    url = mirror://gnome/sources/vinagre/3.20/vinagre-3.20.0.tar.xz;
+    sha256 = "0525e08eb6f70e8e3c436d474cbf2ee92f9fa8418bd0b56eb2e4fd36dc96f55a";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/adwaita-icon-theme/src.nix b/pkgs/desktops/gnome-3/3.20/core/adwaita-icon-theme/src.nix
index 59fc291eb4ef..e7eba88d2a3d 100644
--- a/pkgs/desktops/gnome-3/3.20/core/adwaita-icon-theme/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/adwaita-icon-theme/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "adwaita-icon-theme-3.18.0";
+  name = "adwaita-icon-theme-3.20";
 
   src = fetchurl {
-    url = mirror://gnome/sources/adwaita-icon-theme/3.18/adwaita-icon-theme-3.18.0.tar.xz;
-    sha256 = "5e9ce726001fdd8ee93c394fdc3cdb9e1603bbed5b7c62df453ccf521ec50e58";
+    url = mirror://gnome/sources/adwaita-icon-theme/3.20/adwaita-icon-theme-3.20.tar.xz;
+    sha256 = "7a0a887349f340dd644032f89d81264b694c4b006bd51af1c2c368d431e7ae35";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/baobab/src.nix b/pkgs/desktops/gnome-3/3.20/core/baobab/src.nix
index b8e5c9af3cf8..e76a535060be 100644
--- a/pkgs/desktops/gnome-3/3.20/core/baobab/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/baobab/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "baobab-3.18.1";
+  name = "baobab-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/baobab/3.18/baobab-3.18.1.tar.xz;
-    sha256 = "c2ac90426390e77147446a290c1480c49936c0a224f740b555ddaec2675b44b5";
+    url = mirror://gnome/sources/baobab/3.20/baobab-3.20.0.tar.xz;
+    sha256 = "5cdd65b287079cdfafe92b6170fc7bebae5309d4e19adafcd64dc4837e627d07";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/dconf-editor/src.nix b/pkgs/desktops/gnome-3/3.20/core/dconf-editor/src.nix
index aef30cf0820a..832366c5e68b 100644
--- a/pkgs/desktops/gnome-3/3.20/core/dconf-editor/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/dconf-editor/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "dconf-editor-3.18.2";
+  name = "dconf-editor-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/dconf-editor/3.18/dconf-editor-3.18.2.tar.xz;
-    sha256 = "a7957f5274b5b20c2dfdead5ebf42321c82fae1326465413cbafb61ede89bc75";
+    url = mirror://gnome/sources/dconf-editor/3.20/dconf-editor-3.20.0.tar.xz;
+    sha256 = "23d4c854e2924e4acea01b7cb79460dc06e512ac0546ca17af3980a568e5a760";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/eog/src.nix b/pkgs/desktops/gnome-3/3.20/core/eog/src.nix
index 444d66fbb31a..63518d23f54e 100644
--- a/pkgs/desktops/gnome-3/3.20/core/eog/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/eog/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "eog-3.18.2";
+  name = "eog-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/eog/3.18/eog-3.18.2.tar.xz;
-    sha256 = "dc2d16e3754cad12703261fe586e7599c4df2e39282f6c28681a514f749fe636";
+    url = mirror://gnome/sources/eog/3.20/eog-3.20.0.tar.xz;
+    sha256 = "db715c172443c670dd959d1e6170a403018ed71b77dfd8732ac665a3b53e7e2b";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/epiphany/src.nix b/pkgs/desktops/gnome-3/3.20/core/epiphany/src.nix
index 2daa8ecc24e1..dca7a02c6eed 100644
--- a/pkgs/desktops/gnome-3/3.20/core/epiphany/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/epiphany/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "epiphany-3.18.3";
+  name = "epiphany-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/epiphany/3.18/epiphany-3.18.3.tar.xz;
-    sha256 = "cd4e9ce588c4c66109547d93999d9740d338c3f9dbfbc2143cf2cbb74260def9";
+    url = mirror://gnome/sources/epiphany/3.20/epiphany-3.20.0.tar.xz;
+    sha256 = "c368e652343f8c1e87c04e1fd11649dbeee4f7c5bdb216de48bcb70f986b0974";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/evince/src.nix b/pkgs/desktops/gnome-3/3.20/core/evince/src.nix
index 17dca072e777..1f20db4a97e9 100644
--- a/pkgs/desktops/gnome-3/3.20/core/evince/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/evince/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "evince-3.18.2";
+  name = "evince-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/evince/3.18/evince-3.18.2.tar.xz;
-    sha256 = "42ad6c7354d881a9ecab136ea84ff867acb942605bcfac48b6c12e1c2d8ecb17";
+    url = mirror://gnome/sources/evince/3.20/evince-3.20.0.tar.xz;
+    sha256 = "cf8358a453686c2a7f85d245f83fe918c0ce02eb6532339f3e02e31249a5a280";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/evolution-data-server/src.nix b/pkgs/desktops/gnome-3/3.20/core/evolution-data-server/src.nix
index 5b465be415be..58d35bd4556c 100644
--- a/pkgs/desktops/gnome-3/3.20/core/evolution-data-server/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/evolution-data-server/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "evolution-data-server-3.18.4";
+  name = "evolution-data-server-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/evolution-data-server/3.18/evolution-data-server-3.18.4.tar.xz;
-    sha256 = "0b756f05feae538676832acc122407046a89d4dd32da725789229dc3c416433f";
+    url = mirror://gnome/sources/evolution-data-server/3.20/evolution-data-server-3.20.0.tar.xz;
+    sha256 = "05f2e84fd5b02f9a526ffd549753af564f54c56047b5126aeecb28a8a0fa4f4b";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gcr/src.nix b/pkgs/desktops/gnome-3/3.20/core/gcr/src.nix
index 6f2d0fd29b31..d166f033266c 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gcr/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gcr/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gcr-3.18.0";
+  name = "gcr-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gcr/3.18/gcr-3.18.0.tar.xz;
-    sha256 = "d4d16da5af55148a694055835ccd07ad34daf0ad03bdad929bf7cad15637ce00";
+    url = mirror://gnome/sources/gcr/3.20/gcr-3.20.0.tar.xz;
+    sha256 = "90572c626d8a708225560c42b4421f7941315247fa1679d4ef569bde7f4bb379";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/geocode-glib/src.nix b/pkgs/desktops/gnome-3/3.20/core/geocode-glib/src.nix
index b541834a1c2a..077cc4e833fe 100644
--- a/pkgs/desktops/gnome-3/3.20/core/geocode-glib/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/geocode-glib/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "geocode-glib-3.18.1";
+  name = "geocode-glib-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/geocode-glib/3.18/geocode-glib-3.18.1.tar.xz;
-    sha256 = "75d12bf82575449b8290b7463e8b6cf1b99f2c9942db6391a3d5b0bbb600c365";
+    url = mirror://gnome/sources/geocode-glib/3.20/geocode-glib-3.20.0.tar.xz;
+    sha256 = "5f2264238e9481a95ca260ba2c652bebd247ec1852a27ded5b126117eb1bb6ba";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-backgrounds/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-backgrounds/src.nix
index b191826a2d01..23a31263bcf8 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-backgrounds/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-backgrounds/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-backgrounds-3.18.0";
+  name = "gnome-backgrounds-3.20";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-backgrounds/3.18/gnome-backgrounds-3.18.0.tar.xz;
-    sha256 = "aa560f0e5f12a308dd36aaac2fff32916abd61d42f47b4bc42c8c7011bf2a7b9";
+    url = mirror://gnome/sources/gnome-backgrounds/3.20/gnome-backgrounds-3.20.tar.xz;
+    sha256 = "d66c6e165e5c16b79ee4ab83102fa73fa20ce4e14191036ee68e8e82cf537127";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-calculator/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-calculator/src.nix
index 41b03825303a..aa7492d7407a 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-calculator/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-calculator/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-calculator-3.18.3";
+  name = "gnome-calculator-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-calculator/3.18/gnome-calculator-3.18.3.tar.xz;
-    sha256 = "c376a4a14a3f7946b799b8458ac4cf2694735fc7c20e90cfda29e209439e32ff";
+    url = mirror://gnome/sources/gnome-calculator/3.20/gnome-calculator-3.20.0.tar.xz;
+    sha256 = "504da356f4ab9d2a6ec989e2769ccf00afdbfb5aa8bd57e60c1e8f21652e0c92";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-control-center/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-control-center/src.nix
index 87263aef6854..ba9142ed0961 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-control-center/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-control-center/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-control-center-3.18.2";
+  name = "gnome-control-center-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-control-center/3.18/gnome-control-center-3.18.2.tar.xz;
-    sha256 = "36fe6157247d2b7c8a98dbb3dbcde1c3a6f9e5e8fcc9ccf357e2b2417578f8ad";
+    url = mirror://gnome/sources/gnome-control-center/3.20/gnome-control-center-3.20.0.tar.xz;
+    sha256 = "b7e7307612e244a8ba15a3bb5dc0d12a043b93381a3939515e585558b064d683";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-desktop/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-desktop/src.nix
index 3a864781f927..33a688e9d8d1 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-desktop/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-desktop/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-desktop-3.18.2";
+  name = "gnome-desktop-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-desktop/3.18/gnome-desktop-3.18.2.tar.xz;
-    sha256 = "ddd46d022de137543a71f50c7392b32f9b98d5d3f2b53040b35f5802de2e7b56";
+    url = mirror://gnome/sources/gnome-desktop/3.20/gnome-desktop-3.20.0.tar.xz;
+    sha256 = "18c7f818cfd91e25d242785c14d0d46dd8eeca3a0bde46949d387987badab08d";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-dictionary/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-dictionary/src.nix
index 07fe6eceb13b..249cb314c2aa 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-dictionary/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-dictionary/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-dictionary-3.18.1";
+  name = "gnome-dictionary-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-dictionary/3.18/gnome-dictionary-3.18.1.tar.xz;
-    sha256 = "92cf2d519335b125018468c22405499fdb320e4446201c7b0f55f1a441bf05cc";
+    url = mirror://gnome/sources/gnome-dictionary/3.20/gnome-dictionary-3.20.0.tar.xz;
+    sha256 = "efb36377d46eff9291d3b8fec37baab2355f9dc8bc7edb791b6a625574716121";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-disk-utility/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-disk-utility/src.nix
index 9014ce2effb6..b6ab34e0d6f7 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-disk-utility/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-disk-utility/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-disk-utility-3.18.3.1";
+  name = "gnome-disk-utility-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-disk-utility/3.18/gnome-disk-utility-3.18.3.1.tar.xz;
-    sha256 = "652e6332bcf987b15621ebcefc2c14f360b21b7295f94fded6ecfc40c45ae4e8";
+    url = mirror://gnome/sources/gnome-disk-utility/3.20/gnome-disk-utility-3.20.0.tar.xz;
+    sha256 = "31c20cb086aa1bf3ac466607aeca4ebf45a9c46f273b91a322c987091da32eab";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-keyring/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-keyring/src.nix
index a9ad02a6217e..88179fff3c7e 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-keyring/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-keyring/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-keyring-3.18.3";
+  name = "gnome-keyring-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-keyring/3.18/gnome-keyring-3.18.3.tar.xz;
-    sha256 = "3f670dd61789bdda75b9c9e31e289bf7b1d23ba012433474790081ba7dc0ed98";
+    url = mirror://gnome/sources/gnome-keyring/3.20/gnome-keyring-3.20.0.tar.xz;
+    sha256 = "bc17cecd748a0e46e302171d11c3ae3d76bba5258c441fabec3786f418e7ec99";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-online-accounts/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-online-accounts/src.nix
index 3dd7f17a42e7..704bf9f116ff 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-online-accounts/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-online-accounts/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-online-accounts-3.18.3";
+  name = "gnome-online-accounts-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-online-accounts/3.18/gnome-online-accounts-3.18.3.tar.xz;
-    sha256 = "bfb983831af8b1fbd81b70befda7683a38f86ca4cc911f763ae31207306e3827";
+    url = mirror://gnome/sources/gnome-online-accounts/3.20/gnome-online-accounts-3.20.0.tar.xz;
+    sha256 = "c98233914c455dc21f8c73904dd2881bee6bfa117a5bdc573ba3a8550c36a460";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-session/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-session/src.nix
index 41c48b7f5347..a15fb109820e 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-session/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-session/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-session-3.18.1.2";
+  name = "gnome-session-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-session/3.18/gnome-session-3.18.1.2.tar.xz;
-    sha256 = "b37d823d57ff2e3057401a426279954699cfe1e44e59a4cbdd941687ff928a45";
+    url = mirror://gnome/sources/gnome-session/3.20/gnome-session-3.20.0.tar.xz;
+    sha256 = "66ff72379a2e7ee11ab7fcec37ad911d36f12471845dc7755e1ce55d29301b34";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-settings-daemon/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-settings-daemon/src.nix
index fea0cf72cd99..c91d893cd71d 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-settings-daemon/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-settings-daemon/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-settings-daemon-3.18.2";
+  name = "gnome-settings-daemon-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-settings-daemon/3.18/gnome-settings-daemon-3.18.2.tar.xz;
-    sha256 = "3071c7258f22684f7f64b7f735821e4cb25f59fc4665eb08e8d86b560e72fc6f";
+    url = mirror://gnome/sources/gnome-settings-daemon/3.20/gnome-settings-daemon-3.20.0.tar.xz;
+    sha256 = "bb2e40b3566f9014315765fc4d40f749ccf284727277294cdfb7707ced162c6c";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-shell-extensions/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-shell-extensions/src.nix
index 96ad5a9c84b9..d8abf0e59484 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-shell-extensions/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-shell-extensions/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-shell-extensions-3.18.3";
+  name = "gnome-shell-extensions-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-shell-extensions/3.18/gnome-shell-extensions-3.18.3.tar.xz;
-    sha256 = "2bb3726decf14a31ae35755c049d8f03425231857c42ed27f01854af755ec035";
+    url = mirror://gnome/sources/gnome-shell-extensions/3.20/gnome-shell-extensions-3.20.0.tar.xz;
+    sha256 = "cc97e8627245038821c9f61e684a56c4dfc08c5f86e38d7a6750da0fc40acc87";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-shell/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-shell/src.nix
index 5d0ee821394c..c6e63c33e9c8 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-shell/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-shell/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-shell-3.18.3";
+  name = "gnome-shell-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-shell/3.18/gnome-shell-3.18.3.tar.xz;
-    sha256 = "8517baf8606f970ebf38222411eb7563cab2ae5efbfb088954ce23705b67519b";
+    url = mirror://gnome/sources/gnome-shell/3.20/gnome-shell-3.20.0.tar.xz;
+    sha256 = "ee69f461dd3d03caf788dfc64241275868ec0bcd1ef814f3cd2803c25796b888";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-system-monitor/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-system-monitor/src.nix
index ab800c1aecc8..168f5671b101 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-system-monitor/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-system-monitor/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-system-monitor-3.18.2";
+  name = "gnome-system-monitor-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-system-monitor/3.18/gnome-system-monitor-3.18.2.tar.xz;
-    sha256 = "9e4a5d6aefa362448f301907fe07f3889e3dd7824922ceef8c48a7808be3e666";
+    url = mirror://gnome/sources/gnome-system-monitor/3.20/gnome-system-monitor-3.20.0.tar.xz;
+    sha256 = "00981b6334ab35cfa186013f1ea0f815bc472c49da4b6764dd716f87e4b49033";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-terminal/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-terminal/src.nix
index 2827ca7c65c1..1979e9c625e2 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-terminal/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-terminal/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-terminal-3.18.2";
+  name = "gnome-terminal-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-terminal/3.18/gnome-terminal-3.18.2.tar.xz;
-    sha256 = "5e35c0fa1395258bab83952cfabe4c1828b8655bcd761f8faed70b452bd89efa";
+    url = mirror://gnome/sources/gnome-terminal/3.20/gnome-terminal-3.20.0.tar.xz;
+    sha256 = "2fe7f6bd3ca4e93ce156f83e673b9e8c3f0155b6bc603e109edc942718eb4150";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-themes-standard/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-themes-standard/src.nix
index c352242537a8..79e6e2462c85 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-themes-standard/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-themes-standard/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-themes-standard-3.18.0";
+  name = "gnome-themes-standard-3.20";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-themes-standard/3.18/gnome-themes-standard-3.18.0.tar.xz;
-    sha256 = "e646eb04c225282b7df7fff65741adaad4cf9ed2c12616b7310e7edd27d2bacb";
+    url = mirror://gnome/sources/gnome-themes-standard/3.20/gnome-themes-standard-3.20.tar.xz;
+    sha256 = "1cde84b34da310e6f2d403bfdbe9abb0798e5f07a1d1b4fde82af8e97edd3bdc";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-user-docs/src.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-user-docs/src.nix
index 61bbcf576cee..34915dd2a667 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-user-docs/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-user-docs/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-user-docs-3.18.1";
+  name = "gnome-user-docs-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-user-docs/3.18/gnome-user-docs-3.18.1.tar.xz;
-    sha256 = "83e52528de6afe4412679d7fd8c7f8124b07770b4e291592f24e9e50657efae4";
+    url = mirror://gnome/sources/gnome-user-docs/3.20/gnome-user-docs-3.20.0.tar.xz;
+    sha256 = "97237c95f8df69e141f1603cf194ca7b1be8578b0a011c6b65358b7d2a785933";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gsettings-desktop-schemas/src.nix b/pkgs/desktops/gnome-3/3.20/core/gsettings-desktop-schemas/src.nix
index a7d5a77a23bd..14199e47dbb3 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gsettings-desktop-schemas/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gsettings-desktop-schemas/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gsettings-desktop-schemas-3.18.1";
+  name = "gsettings-desktop-schemas-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gsettings-desktop-schemas/3.18/gsettings-desktop-schemas-3.18.1.tar.xz;
-    sha256 = "258713b2a3dc6b6590971bcfc81f98d78ea9827d60e2f55ffbe40d9cd0f99a1a";
+    url = mirror://gnome/sources/gsettings-desktop-schemas/3.20/gsettings-desktop-schemas-3.20.0.tar.xz;
+    sha256 = "55a41b533c0ab955e0a36a84d73829451c88b027d8d719955d8f695c35c6d9c1";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/gtksourceview/src.nix b/pkgs/desktops/gnome-3/3.20/core/gtksourceview/src.nix
index 6448f9aa99df..9fabad8eb8ea 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gtksourceview/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gtksourceview/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gtksourceview-3.18.2";
+  name = "gtksourceview-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gtksourceview/3.18/gtksourceview-3.18.2.tar.xz;
-    sha256 = "60f75a9f0039e13a2281fc595b5ef7344afa06732cc53b57d13234bfb0a5b7b2";
+    url = mirror://gnome/sources/gtksourceview/3.20/gtksourceview-3.20.0.tar.xz;
+    sha256 = "0b753cbd49cdfb0fb8bb347e4669dcc233d9c05c1d321429efe93c4e885262fd";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/libgweather/src.nix b/pkgs/desktops/gnome-3/3.20/core/libgweather/src.nix
index e7690af4c2de..a5be2df8ddcf 100644
--- a/pkgs/desktops/gnome-3/3.20/core/libgweather/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/libgweather/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "libgweather-3.18.1";
+  name = "libgweather-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/libgweather/3.18/libgweather-3.18.1.tar.xz;
-    sha256 = "94b2292f8f7616e2aa81b1516befd7b27682b20acecbd5d656b6954990ca7ad0";
+    url = mirror://gnome/sources/libgweather/3.20/libgweather-3.20.0.tar.xz;
+    sha256 = "52629b8e9fcd979377f43a2223cf0e7096d3c3e940faa94021132ee0f879b8d6";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/mutter/src.nix b/pkgs/desktops/gnome-3/3.20/core/mutter/src.nix
index 7fbdae378e51..41c196640f41 100644
--- a/pkgs/desktops/gnome-3/3.20/core/mutter/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/mutter/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "mutter-3.18.2";
+  name = "mutter-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/mutter/3.18/mutter-3.18.2.tar.xz;
-    sha256 = "8a69326f216c7575ed6cd53938b9cfc49b3b359cde95d3b6a7ed46c837261181";
+    url = mirror://gnome/sources/mutter/3.20/mutter-3.20.0.tar.xz;
+    sha256 = "5644d297b69dd3fb465ed9d998e297667c06d9d372e49ded1d788548a38516f5";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/nautilus/src.nix b/pkgs/desktops/gnome-3/3.20/core/nautilus/src.nix
index 9314e202a881..dbd6ca2bf902 100644
--- a/pkgs/desktops/gnome-3/3.20/core/nautilus/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/nautilus/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "nautilus-3.18.5";
+  name = "nautilus-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/nautilus/3.18/nautilus-3.18.5.tar.xz;
-    sha256 = "60a927c0522b4cced9d8f62baed2ee5e2fd4305be4523eb5bc44805971a6cc15";
+    url = mirror://gnome/sources/nautilus/3.20/nautilus-3.20.0.tar.xz;
+    sha256 = "7ca7995a4d6a77871503dc092ae816584b8d1891730e1b9eed1a1e4a16194293";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/totem/src.nix b/pkgs/desktops/gnome-3/3.20/core/totem/src.nix
index a946fe27a637..dafd5085de46 100644
--- a/pkgs/desktops/gnome-3/3.20/core/totem/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/totem/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "totem-3.18.1";
+  name = "totem-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/totem/3.18/totem-3.18.1.tar.xz;
-    sha256 = "d7816eae9606846c44fd508902eae10bdaed28e6d4f621531990d473184107a2";
+    url = mirror://gnome/sources/totem/3.20/totem-3.20.0.tar.xz;
+    sha256 = "077b429054434418a311d6d5e38b35a4ee3716938451f326f519a373c87303df";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/vino/src.nix b/pkgs/desktops/gnome-3/3.20/core/vino/src.nix
index e550fda483ed..b5dea144e603 100644
--- a/pkgs/desktops/gnome-3/3.20/core/vino/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/vino/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "vino-3.18.1";
+  name = "vino-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/vino/3.18/vino-3.18.1.tar.xz;
-    sha256 = "07ec6e78bbecd4ee3fce873eb26932fdda9c7642bb09d17ac36483b996fafe5a";
+    url = mirror://gnome/sources/vino/3.20/vino-3.20.0.tar.xz;
+    sha256 = "ed61d0ba18d9b21a4151c23dd76f17d45d6e66b621a9389578daf88a9266a367";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/yelp-xsl/src.nix b/pkgs/desktops/gnome-3/3.20/core/yelp-xsl/src.nix
index 54c55eaab5a1..750b24993049 100644
--- a/pkgs/desktops/gnome-3/3.20/core/yelp-xsl/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/yelp-xsl/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "yelp-xsl-3.18.1";
+  name = "yelp-xsl-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/yelp-xsl/3.18/yelp-xsl-3.18.1.tar.xz;
-    sha256 = "00870fbe59a1bc7797b385fce16386917e2987c404e9b5a7adcf0036f1c1ba62";
+    url = mirror://gnome/sources/yelp-xsl/3.20/yelp-xsl-3.20.0.tar.xz;
+    sha256 = "9f327887853c40d7332dde8789ee58c0cf678186719cb905e57ae175b8434848";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/yelp/src.nix b/pkgs/desktops/gnome-3/3.20/core/yelp/src.nix
index a32918a02d06..46bc36629477 100644
--- a/pkgs/desktops/gnome-3/3.20/core/yelp/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/yelp/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "yelp-3.18.1";
+  name = "yelp-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/yelp/3.18/yelp-3.18.1.tar.xz;
-    sha256 = "ba3a4eb4717c0ecf4a2e40eff0963fcd12c700c4fb80b83ecaad8b7032256880";
+    url = mirror://gnome/sources/yelp/3.20/yelp-3.20.0.tar.xz;
+    sha256 = "bf1543d2c51199c75674bb3b35e9e5a6ccad96cf732c985cb468e447a525803c";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/core/zenity/src.nix b/pkgs/desktops/gnome-3/3.20/core/zenity/src.nix
index 7fd6d35f4eda..7b32e88a2c06 100644
--- a/pkgs/desktops/gnome-3/3.20/core/zenity/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/zenity/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "zenity-3.18.1.1";
+  name = "zenity-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/zenity/3.18/zenity-3.18.1.1.tar.xz;
-    sha256 = "e6317a03f58b528e2e3330fef5acea39506ec08a7c2aeec5c4f1e7505d43a80a";
+    url = mirror://gnome/sources/zenity/3.20/zenity-3.20.0.tar.xz;
+    sha256 = "02e8759397f813c0a620b93ebeacdab9956191c9dc0d0fcba1815c5ea3f15a48";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/devtools/anjuta/src.nix b/pkgs/desktops/gnome-3/3.20/devtools/anjuta/src.nix
index 34394b686d3a..75b5eaa93425 100644
--- a/pkgs/desktops/gnome-3/3.20/devtools/anjuta/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/devtools/anjuta/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "anjuta-3.18.2";
+  name = "anjuta-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/anjuta/3.18/anjuta-3.18.2.tar.xz;
-    sha256 = "be864f2f1807e1b870697f646294e997d221d5984a135245543b719e501cef8e";
+    url = mirror://gnome/sources/anjuta/3.20/anjuta-3.20.0.tar.xz;
+    sha256 = "a676c587a28f784ec2096775460cd29fafc3f0216c53e0821641bcd9126b6935";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/devtools/devhelp/src.nix b/pkgs/desktops/gnome-3/3.20/devtools/devhelp/src.nix
index acbcedb60439..cde66aa5d980 100644
--- a/pkgs/desktops/gnome-3/3.20/devtools/devhelp/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/devtools/devhelp/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "devhelp-3.18.1";
+  name = "devhelp-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/devhelp/3.18/devhelp-3.18.1.tar.xz;
-    sha256 = "303a162ad294dc6f9984898e501a06dc5d2aa9812b06801c2e39b250d8c51aef";
+    url = mirror://gnome/sources/devhelp/3.20/devhelp-3.20.0.tar.xz;
+    sha256 = "a23375c2e2b2ef6240994bc2327fcacfd42403af6d872d0cba2e16dd45ca1f1d";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/devtools/gdl/src.nix b/pkgs/desktops/gnome-3/3.20/devtools/gdl/src.nix
index 3fd391397999..f9c8802218cd 100644
--- a/pkgs/desktops/gnome-3/3.20/devtools/gdl/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/devtools/gdl/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gdl-3.18.0";
+  name = "gdl-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gdl/3.18/gdl-3.18.0.tar.xz;
-    sha256 = "1499884e4fce375a963cf2b98b90e6724144f9b1f1ac8b84d765f4c85a2140b2";
+    url = mirror://gnome/sources/gdl/3.20/gdl-3.20.0.tar.xz;
+    sha256 = "53d3a3bb9b9be25b3a40c644fdbbb57a5a63ee1f5f839c2266d1cd9779360e8b";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/devtools/gnome-devel-docs/src.nix b/pkgs/desktops/gnome-3/3.20/devtools/gnome-devel-docs/src.nix
index 4926a56fc296..961ade449a51 100644
--- a/pkgs/desktops/gnome-3/3.20/devtools/gnome-devel-docs/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/devtools/gnome-devel-docs/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-devel-docs-3.18.1";
+  name = "gnome-devel-docs-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-devel-docs/3.18/gnome-devel-docs-3.18.1.tar.xz;
-    sha256 = "33d06a27bd41107fcb0cf6d447e113db081c0d08fb2d041317ad2b8abae7d880";
+    url = mirror://gnome/sources/gnome-devel-docs/3.20/gnome-devel-docs-3.20.0.tar.xz;
+    sha256 = "e1397b8ba0bf003e0fb5ccb721e102c96f17f833afe84ff7e32cdb3f65686a8e";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/aisleriot/src.nix b/pkgs/desktops/gnome-3/3.20/games/aisleriot/src.nix
index f67c43bc15e7..8bd32297a477 100644
--- a/pkgs/desktops/gnome-3/3.20/games/aisleriot/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/aisleriot/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "aisleriot-3.18.2";
+  name = "aisleriot-3.20.1";
 
   src = fetchurl {
-    url = mirror://gnome/sources/aisleriot/3.18/aisleriot-3.18.2.tar.xz;
-    sha256 = "0bac8ba11ce37e4e7beddcd173f55ac1630a425399cfabb57e0e500886642fe3";
+    url = mirror://gnome/sources/aisleriot/3.20/aisleriot-3.20.1.tar.xz;
+    sha256 = "fe9d7727e237e421bd6d253918b3caecd1f84dba9d7354610d484a33869f37da";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/five-or-more/src.nix b/pkgs/desktops/gnome-3/3.20/games/five-or-more/src.nix
index 37d9794dc1b4..207917c9772c 100644
--- a/pkgs/desktops/gnome-3/3.20/games/five-or-more/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/five-or-more/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "five-or-more-3.18.0";
+  name = "five-or-more-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/five-or-more/3.18/five-or-more-3.18.0.tar.xz;
-    sha256 = "e1e7cc81b1281382da9a6ab466d97f09561dbaf39031a9b93f0a45221234fe62";
+    url = mirror://gnome/sources/five-or-more/3.20/five-or-more-3.20.0.tar.xz;
+    sha256 = "4290a0e4a1817d76db2f042854efbc580d6ac06f2c42176afac2b412dcd456e0";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/four-in-a-row/src.nix b/pkgs/desktops/gnome-3/3.20/games/four-in-a-row/src.nix
index 0b558106edd3..9b0ebd6e2682 100644
--- a/pkgs/desktops/gnome-3/3.20/games/four-in-a-row/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/four-in-a-row/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "four-in-a-row-3.18.2";
+  name = "four-in-a-row-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/four-in-a-row/3.18/four-in-a-row-3.18.2.tar.xz;
-    sha256 = "458fa0ba35a2640248b3b4a2f162ded27bd6056e146c521760e0ef06961b8356";
+    url = mirror://gnome/sources/four-in-a-row/3.20/four-in-a-row-3.20.0.tar.xz;
+    sha256 = "575c98c56ea4766f07be5ce7c3876144f0d4b17034c5148ae4a39bd9ab79a5f2";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/gnome-chess/src.nix b/pkgs/desktops/gnome-3/3.20/games/gnome-chess/src.nix
index 5cbbb6c9025a..194cd18eb596 100644
--- a/pkgs/desktops/gnome-3/3.20/games/gnome-chess/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/gnome-chess/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-chess-3.18.0";
+  name = "gnome-chess-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-chess/3.18/gnome-chess-3.18.0.tar.xz;
-    sha256 = "c841198935d807618c3cecbf10ed24643390d504e17961717bac455f4e1b37ad";
+    url = mirror://gnome/sources/gnome-chess/3.20/gnome-chess-3.20.0.tar.xz;
+    sha256 = "532a2c66428a501260f318443cb81e2416600c126ca012d7fec1708a9661ce40";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/gnome-klotski/src.nix b/pkgs/desktops/gnome-3/3.20/games/gnome-klotski/src.nix
index 132fc45c5bdb..7d5167087321 100644
--- a/pkgs/desktops/gnome-3/3.20/games/gnome-klotski/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/gnome-klotski/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-klotski-3.18.2";
+  name = "gnome-klotski-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-klotski/3.18/gnome-klotski-3.18.2.tar.xz;
-    sha256 = "e22b7136c4646b1aa6a9cefa8206bc92aed4ac389e891e48551e1804a2748192";
+    url = mirror://gnome/sources/gnome-klotski/3.20/gnome-klotski-3.20.0.tar.xz;
+    sha256 = "77fe56bc21dab59fd126215848e7d231513c5c3ebec557b308b8728d221b1a02";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/gnome-mahjongg/src.nix b/pkgs/desktops/gnome-3/3.20/games/gnome-mahjongg/src.nix
index 214c4a7d6e06..10c022db04df 100644
--- a/pkgs/desktops/gnome-3/3.20/games/gnome-mahjongg/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/gnome-mahjongg/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-mahjongg-3.18.0";
+  name = "gnome-mahjongg-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-mahjongg/3.18/gnome-mahjongg-3.18.0.tar.xz;
-    sha256 = "7034428f5ac04bfd90689ee66894a6948a2ff1bfa2d2548f7559d2134b967405";
+    url = mirror://gnome/sources/gnome-mahjongg/3.20/gnome-mahjongg-3.20.0.tar.xz;
+    sha256 = "d09bb1923636dfd05b6f3a5af8d6fe7b6daa1434e2c06188dd27c96a61cea00a";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/gnome-mines/src.nix b/pkgs/desktops/gnome-3/3.20/games/gnome-mines/src.nix
index c054ef6efd98..5dbae6476613 100644
--- a/pkgs/desktops/gnome-3/3.20/games/gnome-mines/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/gnome-mines/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-mines-3.18.2";
+  name = "gnome-mines-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-mines/3.18/gnome-mines-3.18.2.tar.xz;
-    sha256 = "7e1e0778eb623bb96063944b0397503f964b898c234d30936c24ca1c9063f347";
+    url = mirror://gnome/sources/gnome-mines/3.20/gnome-mines-3.20.0.tar.xz;
+    sha256 = "7775c8d19cda9663a3e6b69d921c9de869278aeff93e249099af2d3c19b970a6";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/gnome-nibbles/src.nix b/pkgs/desktops/gnome-3/3.20/games/gnome-nibbles/src.nix
index d3054b558d2a..4009b56b706a 100644
--- a/pkgs/desktops/gnome-3/3.20/games/gnome-nibbles/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/gnome-nibbles/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-nibbles-3.18.2";
+  name = "gnome-nibbles-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-nibbles/3.18/gnome-nibbles-3.18.2.tar.xz;
-    sha256 = "106cacd8b55aeb6911b4d982071cf599cbec272e01bed6f16f16f9486026e229";
+    url = mirror://gnome/sources/gnome-nibbles/3.20/gnome-nibbles-3.20.0.tar.xz;
+    sha256 = "9773077d73c2c58be3ef546457228d74b1e61cd1501ca213d6d5fbc1b0d478cc";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/gnome-robots/src.nix b/pkgs/desktops/gnome-3/3.20/games/gnome-robots/src.nix
index 130cb2fcef97..7c6607297b1d 100644
--- a/pkgs/desktops/gnome-3/3.20/games/gnome-robots/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/gnome-robots/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-robots-3.18.1";
+  name = "gnome-robots-3.20.0.1";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-robots/3.18/gnome-robots-3.18.1.tar.xz;
-    sha256 = "2e58ffdc4b243a4a3557ba9c84fa1c0129c5ffadbb5c2a20fede48ccf4618090";
+    url = mirror://gnome/sources/gnome-robots/3.20/gnome-robots-3.20.0.1.tar.xz;
+    sha256 = "7e1e2c75d963aceca5a07ec420e625d2c39870d17ad9ba4d352aa53a01f06bde";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/gnome-sudoku/src.nix b/pkgs/desktops/gnome-3/3.20/games/gnome-sudoku/src.nix
index 0699fec31c52..327b7d7374de 100644
--- a/pkgs/desktops/gnome-3/3.20/games/gnome-sudoku/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/gnome-sudoku/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-sudoku-3.18.2";
+  name = "gnome-sudoku-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-sudoku/3.18/gnome-sudoku-3.18.2.tar.xz;
-    sha256 = "4eefde04145d9f4bf30f4327b83929f6bfb8a19b604337c1d75f66e984f8c0ac";
+    url = mirror://gnome/sources/gnome-sudoku/3.20/gnome-sudoku-3.20.0.tar.xz;
+    sha256 = "08369a080eb09ce12cbacd0efbe0f4e7edf07e08b3d15918d0e99a42efb810d9";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/gnome-taquin/src.nix b/pkgs/desktops/gnome-3/3.20/games/gnome-taquin/src.nix
index 7017d94cf990..e3220cf0ada3 100644
--- a/pkgs/desktops/gnome-3/3.20/games/gnome-taquin/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/gnome-taquin/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-taquin-3.18.2";
+  name = "gnome-taquin-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-taquin/3.18/gnome-taquin-3.18.2.tar.xz;
-    sha256 = "26154f5fd9f75b6e9e6857d6a31a9d2ce4814ec81afc6ca3e4643058877d1155";
+    url = mirror://gnome/sources/gnome-taquin/3.20/gnome-taquin-3.20.0.tar.xz;
+    sha256 = "5f5a51f0d063508d739b2a76960bf69503665c5da346df098690a576dc099fcd";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/gnome-tetravex/src.nix b/pkgs/desktops/gnome-3/3.20/games/gnome-tetravex/src.nix
index d73562835e48..5920c0f6bbfe 100644
--- a/pkgs/desktops/gnome-3/3.20/games/gnome-tetravex/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/gnome-tetravex/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-tetravex-3.18.0";
+  name = "gnome-tetravex-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-tetravex/3.18/gnome-tetravex-3.18.0.tar.xz;
-    sha256 = "ea00ff5ea9a3b583c4d755cefa2725dd7b3b0781972af1c56377c7eda48cb579";
+    url = mirror://gnome/sources/gnome-tetravex/3.20/gnome-tetravex-3.20.0.tar.xz;
+    sha256 = "a1bdfa4233484566a01373b19f8c0fb126b7c5728227916a48d2ee012c3cbd62";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/iagno/src.nix b/pkgs/desktops/gnome-3/3.20/games/iagno/src.nix
index 77ef9f02dcc0..7f2b132ac127 100644
--- a/pkgs/desktops/gnome-3/3.20/games/iagno/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/iagno/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "iagno-3.18.2";
+  name = "iagno-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/iagno/3.18/iagno-3.18.2.tar.xz;
-    sha256 = "2ee2954ef459211643fadf74745be79a82592e12750b5cf813e784e2cbbfe1bb";
+    url = mirror://gnome/sources/iagno/3.20/iagno-3.20.0.tar.xz;
+    sha256 = "d338c3abbb5e3fb6f66d99c3bcefaf16bc051d96c7a0f1705587ad4bae329885";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/lightsoff/src.nix b/pkgs/desktops/gnome-3/3.20/games/lightsoff/src.nix
index 6645182b3a42..6c6fc3cc8b33 100644
--- a/pkgs/desktops/gnome-3/3.20/games/lightsoff/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/lightsoff/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "lightsoff-3.18.0";
+  name = "lightsoff-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/lightsoff/3.18/lightsoff-3.18.0.tar.xz;
-    sha256 = "cd5126dae4506363d9196ce8ba083a769d9f8c287fb0008db53cecf6cdc55d61";
+    url = mirror://gnome/sources/lightsoff/3.20/lightsoff-3.20.0.tar.xz;
+    sha256 = "d3603891afe7ca3b3b2c509cad3e32ef6cdac3a7e80fff3b48ca72ea739852bf";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/quadrapassel/src.nix b/pkgs/desktops/gnome-3/3.20/games/quadrapassel/src.nix
index 55b70b7ec58a..adb9253a7caa 100644
--- a/pkgs/desktops/gnome-3/3.20/games/quadrapassel/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/quadrapassel/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "quadrapassel-3.18.0";
+  name = "quadrapassel-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/quadrapassel/3.18/quadrapassel-3.18.0.tar.xz;
-    sha256 = "2cd1d5328ab9e2c7041936e8e7e01157f292aa4428da81175fb1aa15d40ef8e1";
+    url = mirror://gnome/sources/quadrapassel/3.20/quadrapassel-3.20.0.tar.xz;
+    sha256 = "e6fdd182b15aaef5af06604eb48ad883ac19977f2fcf6ebb43b41d9ed13f1eb0";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/swell-foop/src.nix b/pkgs/desktops/gnome-3/3.20/games/swell-foop/src.nix
index 148fe3474742..e26f8475f595 100644
--- a/pkgs/desktops/gnome-3/3.20/games/swell-foop/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/swell-foop/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "swell-foop-3.18.1";
+  name = "swell-foop-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/swell-foop/3.18/swell-foop-3.18.1.tar.xz;
-    sha256 = "b454fb8ccc1d040a7ae08d632a07feecf88a2bf0c172b75b863f2a05e97179f6";
+    url = mirror://gnome/sources/swell-foop/3.20/swell-foop-3.20.0.tar.xz;
+    sha256 = "40532a734dcae6d42a1e4692fd94e395442ff07c134acacf5fce3396c1e352a4";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/games/tali/src.nix b/pkgs/desktops/gnome-3/3.20/games/tali/src.nix
index 12c8aefcd71c..e589b7d80574 100644
--- a/pkgs/desktops/gnome-3/3.20/games/tali/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/games/tali/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "tali-3.18.0";
+  name = "tali-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/tali/3.18/tali-3.18.0.tar.xz;
-    sha256 = "fe785ed2c3eeca8706834a967c0011cfee016008b4e55c1f5e0529b348bc9864";
+    url = mirror://gnome/sources/tali/3.20/tali-3.20.0.tar.xz;
+    sha256 = "6437ab66672c331098e6df44ad708397b6363182d5c08c9ededf711cbf5cb818";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/misc/gitg/src.nix b/pkgs/desktops/gnome-3/3.20/misc/gitg/src.nix
index ac95070b5f59..ad05a219b253 100644
--- a/pkgs/desktops/gnome-3/3.20/misc/gitg/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/misc/gitg/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gitg-3.18.0";
+  name = "gitg-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gitg/3.18/gitg-3.18.0.tar.xz;
-    sha256 = "fa4b7b9c492f13f5f1d864af1281ea377ac8c7619c856e05f533b18989edf421";
+    url = mirror://gnome/sources/gitg/3.20/gitg-3.20.0.tar.xz;
+    sha256 = "1f09f61208349d003f228e51dc9709bd3426960f5585c0e38197bd02b51f3346";
   };
 }
diff --git a/pkgs/desktops/gnome-3/3.20/misc/gnome-tweak-tool/src.nix b/pkgs/desktops/gnome-3/3.20/misc/gnome-tweak-tool/src.nix
index 799087bd9b9b..2f218bdc5e3f 100644
--- a/pkgs/desktops/gnome-3/3.20/misc/gnome-tweak-tool/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/misc/gnome-tweak-tool/src.nix
@@ -1,10 +1,10 @@
 # Autogenerated by maintainers/scripts/gnome.sh update
 
 fetchurl: {
-  name = "gnome-tweak-tool-3.18.1";
+  name = "gnome-tweak-tool-3.20.0";
 
   src = fetchurl {
-    url = mirror://gnome/sources/gnome-tweak-tool/3.18/gnome-tweak-tool-3.18.1.tar.xz;
-    sha256 = "5c2c1103237648413c2d63a941e06b7057d6b102276b5968517753075de29430";
+    url = mirror://gnome/sources/gnome-tweak-tool/3.20/gnome-tweak-tool-3.20.0.tar.xz;
+    sha256 = "60bacc95571f85540f75347590eae597bd9d10983a937aa7cbf2c818ffa925db";
   };
 }
