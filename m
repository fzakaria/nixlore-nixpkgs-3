From: "8084" <klntsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] apply suggestions
Date: Wed, 09 Jan 2019 22:30:25 +0000
Message-ID: <53717.patch.9d874dcbcb2c@nixpkgs.nixlore.dev>
In-Reply-To: <53717@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717/commits/9d874dcbcb2ca03ef22d63a93235c5ae41c31ea1
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../soulseek/nicotine-plus/default.nix        | 19 +++++++------------
 pkgs/top-level/all-packages.nix               |  4 +++-
 2 files changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
index 2a046a0bd2a9..84bb880c3f25 100644
--- a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
+++ b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
@@ -1,16 +1,13 @@
 { stdenv, fetchFromGitHub, python27Packages, lib
-, geoip ? null
-, geolite-legacy ? null
-
+, geoip
 # Nicotine+ supports a country code blocker. This requires a (GPL'ed) library called GeoIP.
 , enableGeoIP ? true
 }:
 
 assert enableGeoIP -> python27Packages.GeoIP != null;
-assert enableGeoIP -> geoip                  != null;
-assert enableGeoIP -> geolite-legacy         != null;
 
 with stdenv.lib;
+with lists;
 
 python27Packages.buildPythonApplication rec {
   pname = "nicotine-plus";
@@ -27,18 +24,16 @@ python27Packages.buildPythonApplication rec {
     miniupnpc
     mutagen
     notify
-  ] ++ lib.lists.optional enableGeoIP
+    ] ++ optional enableGeoIP
      (GeoIP.overrideAttrs (_: {
-       propagatedBuildInputs = lib.lists.singleton
-         (geoip.override  (_: {
-           geoipDatabase = geolite-legacy;
-         }));
+       propagatedBuildInputs = [geoip];
      }));
 
   # Insert real docs directory.
   # os.getcwd() is not needed
-  patchPhase = ''
-    sed -e 's|paths.append(os.getcwd())|paths.append("'"$out"/doc'")|' -i ./pynicotine/gtkgui/frame.py
+  postPatch = ''
+    substituteInPlace ./pynicotine/gtkgui/frame.py \
+      --replace "paths.append(os.getcwd())" "paths.append('"$out"/doc')"
   '';
 
   postFixup = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e91dd0cb783e..af5879ce5c52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18403,7 +18403,9 @@ in
 
   natron = callPackage ../applications/video/natron { };
 
-  nicotine-plus = callPackage ../applications/networking/soulseek/nicotine-plus { };
+  nicotine-plus = callPackage ../applications/networking/soulseek/nicotine-plus {
+    geoip = geoipWithDatabase;
+  };
 
   notion = callPackage ../applications/window-managers/notion { };
 
