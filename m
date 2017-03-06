From: "0bobthejanitor" <0bobthejanitor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libqmlbind: init at 0.2.0
Date: Mon, 06 Mar 2017 03:17:59 +0000
Message-ID: <23547.patch.7b48e64812a0@nixpkgs.nixlore.dev>
In-Reply-To: <23547@nixpkgs.nixlore.dev>
References: <23547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23547/commits/7b48e64812a0294f215b527d4262116035e5787a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libqmlbind/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libqmlbind/default.nix b/pkgs/development/libraries/libqmlbind/default.nix
index 513886139028..35f70cdc85fe 100644
--- a/pkgs/development/libraries/libqmlbind/default.nix
+++ b/pkgs/development/libraries/libqmlbind/default.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
 
   src = fetchgit {
     url = "https://github.com/seanchas116/libqmlbind";
-    rev = "7ca90d1993934cd7748da7ed89484802290b9489";
+    rev = "refs/tags/v${version}";
     sha256 = "00wm9f6c2pa7587m84831171cwrvxp5y5ndcrr8w668nirnzwvsy";
     deepClone = true;
   };
@@ -15,7 +15,6 @@ stdenv.mkDerivation rec {
   buildInputs = [ libxml2 qt57.full ];
 
   preBuild = ''
-    pushd .
     doxygen Doxyfile
     popd
   '';
@@ -49,5 +48,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     homepage = https://github.com/seanchas116/libqmlbind;
     description = "C bindings for QML, used for binding to other languages";
+    license = with licenses; [ mit fdl13 ];
+    maintainers = [ "0BobTheJanitor <Changing Email>" ]
   };
 }
