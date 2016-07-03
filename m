From: "Sven Slootweg" <jamsoftgamedev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrct2: init at 0.0.4
Date: Sun, 03 Jul 2016 22:35:17 +0000
Message-ID: <16685.patch.9073a1161f60@nixpkgs.nixlore.dev>
In-Reply-To: <16685@nixpkgs.nixlore.dev>
References: <16685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16685/commits/9073a1161f601fc98b1ef8dc45fad9d66cf8908c
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix             |  1 +
 pkgs/games/openrct2/default.nix | 13 ++++++
 pkgs/games/openrct2/engine.nix  | 41 ++++++++++++++++++
 pkgs/games/openrct2/gog.nix     | 73 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  8 ++++
 5 files changed, 136 insertions(+)
 create mode 100644 pkgs/games/openrct2/default.nix
 create mode 100644 pkgs/games/openrct2/engine.nix
 create mode 100644 pkgs/games/openrct2/gog.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index 7cdd9f86ec61..032014a38d1b 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -185,6 +185,7 @@
   joamaki = "Jussi Maki <joamaki@gmail.com>";
   joelmo = "Joel Moberg <joel.moberg@gmail.com>";
   joelteon = "Joel Taylor <me@joelt.io>";
+  joepie91 = "Sven Slootweg <admin@cryto.net>";
   jpbernardy = "Jean-Philippe Bernardy <jeanphilippe.bernardy@gmail.com>";
   jraygauthier = "Raymond Gauthier <jraygauthier@gmail.com>";
   juliendehos = "Julien Dehos <dehos@lisic.univ-littoral.fr>";
diff --git a/pkgs/games/openrct2/default.nix b/pkgs/games/openrct2/default.nix
new file mode 100644
index 000000000000..681707981e51
--- /dev/null
+++ b/pkgs/games/openrct2/default.nix
@@ -0,0 +1,13 @@
+{ stdenv, fetchurl, cmake, pkgconfig, requireFile, makeWrapper, innoextract
+, SDL2, SDL2_ttf, fontconfig, jansson, speexdsp, openssl, curl }:
+
+rec {
+  openrct2 = import ./gog.nix { inherit
+    stdenv requireFile makeWrapper innoextract openrct2-engine;
+  };
+
+  openrct2-engine = import ./engine.nix { inherit
+    stdenv fetchurl cmake pkgconfig
+    SDL2 SDL2_ttf fontconfig jansson speexdsp openssl curl;
+  };
+}
\ No newline at end of file
diff --git a/pkgs/games/openrct2/engine.nix b/pkgs/games/openrct2/engine.nix
new file mode 100644
index 000000000000..b4e855137830
--- /dev/null
+++ b/pkgs/games/openrct2/engine.nix
@@ -0,0 +1,41 @@
+{ stdenv, fetchurl, cmake, pkgconfig
+, SDL2, SDL2_ttf, fontconfig, jansson, speexdsp, openssl, curl }:
+
+let
+  originalExecutable = "setup_rollercoaster_tycoon_2.exe";
+in
+  stdenv.mkDerivation rec {
+    name = "openrct2-engine-${version}";
+    version = "0.0.4";
+
+    meta = {
+      description = ''An open source re-implementation of Roller Coaster Tycoon 2'';
+      longDescription = ''
+        OpenRCT2 is an open-source re-implementation of RollerCoaster
+        Tycoon 2 (RCT2). The gameplay revolves around building and
+        maintaining an amusement park containing attractions, shops
+        and facilities. The player must try to make a profit and
+        maintain a good park reputation whilst keeping the guests
+        happy. OpenRCT2 allows for both scenario and sandbox play.
+
+        Scenarios require the player to complete a certain objective
+        in a set time limit whilst sandbox allows the player to build
+        a more flexible park with optionally no restrictions or
+        finance.
+      '';
+      homepage = http://www.openrct2.website/;
+      license = stdenv.lib.licenses.gpl3;
+      platforms = stdenv.lib.platforms.linux;
+      maintainers = with stdenv.lib.maintainers; [ joepie91 ];
+    };
+
+    src = fetchurl {
+      url = "https://github.com/OpenRCT2/OpenRCT2/archive/v${version}.tar.gz";
+      sha256 = "1as0xf6zjxsjawllkjhbfdnaw7r78n8fq22kadl63dycwcfvzjzb";
+    };
+
+    buildInputs = [
+      cmake pkgconfig
+      SDL2 SDL2_ttf fontconfig jansson speexdsp openssl curl
+    ];
+  }
\ No newline at end of file
diff --git a/pkgs/games/openrct2/gog.nix b/pkgs/games/openrct2/gog.nix
new file mode 100644
index 000000000000..8c82646f3063
--- /dev/null
+++ b/pkgs/games/openrct2/gog.nix
@@ -0,0 +1,73 @@
+{ stdenv, requireFile, makeWrapper, innoextract, openrct2-engine }:
+
+let
+  originalExecutable = "setup_rollercoaster_tycoon_2.exe";
+in
+  stdenv.mkDerivation rec {
+    name = "openrct2-${version}";
+    version = "0.0.4";
+
+    meta = {
+      description = ''An open source re-implementation of Roller Coaster Tycoon 2 (using GOG assets)'';
+      longDescription = ''
+        This package will attempt to install OpenRCT2 using the assets
+        from the GOG installer for RollerCoaster Tycoon 2: Triple Thrill
+        Pack. If you just want to install OpenRCT2 itself and specify the
+        assets manually, install 'openrct2-engine' instead.
+
+        OpenRCT2 is an open-source re-implementation of RollerCoaster
+        Tycoon 2 (RCT2). The gameplay revolves around building and
+        maintaining an amusement park containing attractions, shops
+        and facilities. The player must try to make a profit and
+        maintain a good park reputation whilst keeping the guests
+        happy. OpenRCT2 allows for both scenario and sandbox play.
+
+        Scenarios require the player to complete a certain objective
+        in a set time limit whilst sandbox allows the player to build
+        a more flexible park with optionally no restrictions or
+        finance.
+      '';
+      homepage = http://www.openrct2.website/;
+      license = stdenv.lib.licenses.unfree;
+      platforms = stdenv.lib.platforms.linux;
+      maintainers = with stdenv.lib.maintainers; [ joepie91 ];
+    };
+
+    src = requireFile {
+      message = ''
+        OpenRCT2 requires the assets of the original RollerCoaster Tycoon 2 game to run.
+        To automatically extract these assets, you should provide the GOG installer, using
+        a command that looks something like this:
+
+          nix-prefetch-url file:///path/to/${originalExecutable}
+
+        ... or alternatively, install 'openrct2-engine' instead. The game will then ask you
+            to locate the asset directory when you start it for the first time.
+      '';
+      name = originalExecutable;
+      sha256 = "68c2a43388967dbdf45e716263eab6bd1d9c8fb51e8d89a76a028e97754618da";
+    };
+
+    phases = "unpackPhase installPhase";
+
+    buildInputs = [
+      openrct2-engine makeWrapper
+    ];
+
+    unpackPhase = ''
+      ${innoextract}/bin/innoextract -egd original_assets/ ${src}
+      cd original_assets
+    '';
+
+    installPhase = ''
+      echo "Moving assets..."
+      mkdir -p "$out/assets"
+      mv app/* "$out/assets/"
+
+      # Temporary workaround for OpenRCT2/OpenRCT2#3981
+      # WARNING: this will modify the configuration file in the user's homedir on every launch.
+      echo "Patching in asset path configuration..."
+      makeWrapper "${openrct2-engine}/bin/openrct2" "$out/bin/openrct2" \
+        --run "${openrct2-engine}/bin/openrct2 set-rct2 $out/assets/"
+    '';
+  }
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c922e22f1317..6cd7f76ef43e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -53,6 +53,8 @@ in
 
   callPackage_i686 = lib.callPackageWith (pkgsi686Linux // pkgsi686Linux.xorg);
 
+  callPackages_i686 = lib.callPackagesWith (pkgsi686Linux // pkgsi686Linux.xorg);
+
   forceNativeDrv = drv : if crossSystem == null then drv else
     (drv // { crossDrv = drv.nativeDrv; });
 
@@ -15430,6 +15432,12 @@ in
 
   openmw = callPackage ../games/openmw { };
 
+  inherit (callPackages_i686 ../games/openrct2 {
+      stdenv = stdenv_32bit;
+    })
+    openrct2
+    openrct2-engine;
+
   openra = callPackage ../games/openra { lua = lua5_1; };
 
   openrw = callPackage ../games/openrw { };
