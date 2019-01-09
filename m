From: "8084" <klntsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] added: GeoIP
Date: Wed, 09 Jan 2019 22:30:22 +0000
Message-ID: <53717.patch.18f1a270b182@nixpkgs.nixlore.dev>
In-Reply-To: <53717@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717/commits/18f1a270b18299ca4066106ee2bf02167b2f6534
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../soulseek/nicotine-plus/default.nix        | 25 ++++++++++++++++---
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
index 12238a748eac..ab2270c43b84 100644
--- a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
+++ b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
@@ -1,4 +1,14 @@
-{ stdenv, fetchFromGitHub, python27Packages }:
+{ stdenv, fetchFromGitHub, python27Packages, lib
+, geoip ? null
+, geolite-legacy ? null
+
+# Nicotine+ supports a country code blocker. This requires a (GPL'ed) library called GeoIP.
+, enableGeoIP ? true
+}:
+
+assert enableGeoIP -> python27Packages.GeoIP != null;
+assert enableGeoIP -> geoip                  != null;
+assert enableGeoIP -> geolite-legacy         != null;
 
 with stdenv.lib;
 
@@ -12,16 +22,23 @@ python27Packages.buildPythonApplication rec {
     sha256 = "11j2qm67sszfqq730czsr2zmpgkghsb50556ax1vlpm7rw3gm33c";
   };
 
-  # TODO: include GeoIP as an optional dependency
   propagatedBuildInputs = with python27Packages; [
     pygtk
     miniupnpc
     mutagen
     notify
-  ];
+  ] ++ lib.lists.optional enableGeoIP
+     (GeoIP.overrideAttrs (_: {
+       propagatedBuildInputs = lib.lists.singleton
+         (geoip.override  (_: {
+           geoipDatabase = geolite-legacy;
+         }));
+     }));
+
+  postFixup = "mv $out/bin/nicotine $out/bin/nicotine-plus";
 
   meta = {
-    description = "A graphical client for the SoulSeek peer-to-peer system ";
+    description = "A graphical client for the SoulSeek peer-to-peer system";
     homepage = https://www.nicotine-plus.org;
     license = licenses.gpl3;
     maintainers = with maintainers; [ klntsky ];
