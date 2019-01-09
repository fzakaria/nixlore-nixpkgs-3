From: "8084" <klntsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] apply suggestions
Date: Wed, 09 Jan 2019 22:30:26 +0000
Message-ID: <53717.patch.d19e38445199@nixpkgs.nixlore.dev>
In-Reply-To: <53717@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717/commits/d19e38445199030c7f8cbe78df9fdfef24307c4f
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/soulseek/nicotine-plus/default.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
index 84bb880c3f25..c2a0bec11d77 100644
--- a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
+++ b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
@@ -1,13 +1,6 @@
-{ stdenv, fetchFromGitHub, python27Packages, lib
-, geoip
-# Nicotine+ supports a country code blocker. This requires a (GPL'ed) library called GeoIP.
-, enableGeoIP ? true
-}:
-
-assert enableGeoIP -> python27Packages.GeoIP != null;
+{ stdenv, fetchFromGitHub, python27Packages, lib, geoip }:
 
 with stdenv.lib;
-with lists;
 
 python27Packages.buildPythonApplication rec {
   pname = "nicotine-plus";
@@ -24,10 +17,8 @@ python27Packages.buildPythonApplication rec {
     miniupnpc
     mutagen
     notify
-    ] ++ optional enableGeoIP
-     (GeoIP.overrideAttrs (_: {
-       propagatedBuildInputs = [geoip];
-     }));
+    (GeoIP.override { inherit geoip; })
+  ];
 
   # Insert real docs directory.
   # os.getcwd() is not needed
