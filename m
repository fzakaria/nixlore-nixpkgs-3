From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] pebble-sdk: Cleanups from a few months of nixpkgs changes.
Date: Sat, 17 Feb 2018 20:26:15 +0000
Message-ID: <35083.patch.cef13e258589@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083/commits/cef13e2585895be1260908c4d30422076e345a15
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/pebblesdk/default.nix     | 5 +++--
 pkgs/development/mobile/pebblesdk/pebble-libs.nix | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/mobile/pebblesdk/default.nix b/pkgs/development/mobile/pebblesdk/default.nix
index ec5f501c0ba7..7401f609e1d8 100644
--- a/pkgs/development/mobile/pebblesdk/default.nix
+++ b/pkgs/development/mobile/pebblesdk/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   pythonEnv = (python27.withPackages (ps: with ps; builtins.attrValues pebble-libs ++
     [ colorama httplib2 oauth2client packaging progressbar2 pyasn1 pygeoip
-      pyparsing pyqrcode requests2 websocket_client wrapPython ]));
+      pyparsing pyqrcode requests virtualenv websocket_client wrapPython ]));
 
   buildInputs = [ makeWrapper pythonEnv ];
   # Pebble needs some extra environment variables, and the compiler needs to be
@@ -59,7 +59,8 @@ stdenv.mkDerivation rec {
      --prefix LD_LIBRARY_PATH : "${pebble-rpath}" \
      --set PEBBLE_PATH $out/ \
      --set PEBBLE_TOOLCHAIN_PATH $out/arm-cs-tools/bin \
-     --set PHONESIM_PATH ${pebble-libs.pypkjs}/bin/pypkjs
+     --set PHONESIM_PATH ${pebble-libs.pypkjs}/bin/pypkjs \
+     --set PATH $PATH:${nodejs}/bin
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/mobile/pebblesdk/pebble-libs.nix b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
index 777a0e6489f5..e6ea05e49ec4 100644
--- a/pkgs/development/mobile/pebblesdk/pebble-libs.nix
+++ b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
@@ -37,7 +37,7 @@ rec {
       pygeoip
       pypng
       dateutil
-      requests2
+      requests
       sh
       six
       websocket_client
