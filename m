From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: remove unneeded let-inherit pairs
Date: Tue, 06 Nov 2018 22:49:35 +0000
Message-ID: <49843.patch.84a8a82eef0f@nixpkgs.nixlore.dev>
In-Reply-To: <49843@nixpkgs.nixlore.dev>
References: <49843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49843/commits/84a8a82eef0f8aeef52b94ca49e1b4f539227b56
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found by (shameless plug) nix-linter
(https://github.com/synthetica9/nix-linter)
---
 pkgs/applications/audio/cantata/default.nix              | 5 ++---
 pkgs/applications/audio/hybridreverb2/default.nix        | 5 ++---
 pkgs/applications/misc/albert/default.nix                | 5 +----
 pkgs/applications/misc/tootle/default.nix                | 4 +---
 pkgs/applications/networking/transporter/default.nix     | 4 +---
 pkgs/development/interpreters/love/0.10.nix              | 5 +----
 pkgs/development/interpreters/love/11.1.nix              | 5 +----
 pkgs/development/libraries/cxxtest/default.nix           | 6 ++----
 pkgs/development/libraries/libcloudproviders/default.nix | 4 +---
 pkgs/development/libraries/mypaint-brushes/default.nix   | 4 +---
 pkgs/development/libraries/pcre/default.nix              | 5 +----
 pkgs/development/ocaml-modules/expat/0.9.nix             | 4 +---
 .../python-modules/pyside/generatorrunner.nix            | 3 +--
 pkgs/games/90secondportraits/default.nix                 | 4 ++--
 pkgs/games/duckmarines/default.nix                       | 4 ++--
 pkgs/games/mrrescue/default.nix                          | 9 +++++----
 pkgs/games/orthorobot/default.nix                        | 4 ++--
 pkgs/games/rimshot/default.nix                           | 6 +++---
 pkgs/games/sienna/default.nix                            | 6 +++---
 pkgs/games/vapor/default.nix                             | 8 ++++----
 pkgs/tools/backup/lvmsync/default.nix                    | 7 +------
 pkgs/tools/misc/peruse/default.nix                       | 5 +----
 pkgs/tools/networking/tlspool/default.nix                | 5 +----
 pkgs/tools/security/krunner-pass/default.nix             | 5 +----
 pkgs/tools/system/ps_mem/default.nix                     | 4 +---
 25 files changed, 42 insertions(+), 84 deletions(-)

diff --git a/pkgs/applications/audio/cantata/default.nix b/pkgs/applications/audio/cantata/default.nix
index 2cc7c5acd4e8..23740969e72c 100644
--- a/pkgs/applications/audio/cantata/default.nix
+++ b/pkgs/applications/audio/cantata/default.nix
@@ -28,15 +28,14 @@ assert withOnlineServices -> withTaglib;
 assert withReplaygain -> withTaglib;
 
 let
-  version = "2.3.2";
-  pname = "cantata";
   fstat = x: fn: "-DENABLE_" + fn + "=" + (if x then "ON" else "OFF");
   fstats = x: map (fstat x);
 
   withUdisks = (withTaglib && withDevices);
 
 in stdenv.mkDerivation rec {
-  inherit pname version;
+  version = "2.3.2";
+  pname = "cantata";
 
   src = fetchFromGitHub {
     owner  = "CDrummond";
diff --git a/pkgs/applications/audio/hybridreverb2/default.nix b/pkgs/applications/audio/hybridreverb2/default.nix
index e261ad0d6281..ee7246c37c09 100644
--- a/pkgs/applications/audio/hybridreverb2/default.nix
+++ b/pkgs/applications/audio/hybridreverb2/default.nix
@@ -3,14 +3,13 @@
   epoxy, at-spi2-core, dbus, curl, fftwFloat }:
 
 let
-  pname = "HybridReverb2";
-  version = "2.1.1";
   owner = "jpcima";
   DBversion = "1.0.0";
 in
 
 stdenv.mkDerivation rec {
-  inherit pname version;
+  pname = "HybridReverb2";
+  version = "2.1.1";
 
   impulseDB = fetchzip {
     url = "https://github.com/${owner}/${pname}-impulse-response-database/archive/v${DBversion}.zip";
diff --git a/pkgs/applications/misc/albert/default.nix b/pkgs/applications/misc/albert/default.nix
index 8daa8eb425b7..ab9244ed0505 100644
--- a/pkgs/applications/misc/albert/default.nix
+++ b/pkgs/applications/misc/albert/default.nix
@@ -1,12 +1,9 @@
 { mkDerivation, lib, fetchFromGitHub, makeWrapper, qtbase,
   qtdeclarative, qtsvg, qtx11extras, muparser, cmake, python3 }:
 
-let
+mkDerivation rec {
   pname = "albert";
   version = "0.14.22";
-in
-mkDerivation rec {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner  = "albertlauncher";
diff --git a/pkgs/applications/misc/tootle/default.nix b/pkgs/applications/misc/tootle/default.nix
index 1ca83990cedb..04c361d3cdeb 100644
--- a/pkgs/applications/misc/tootle/default.nix
+++ b/pkgs/applications/misc/tootle/default.nix
@@ -5,11 +5,9 @@
 , json-glib, glib, glib-networking
 }:
 
-let
+stdenv.mkDerivation rec {
   pname = "tootle";
   version = "0.2.0";
-in stdenv.mkDerivation rec {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "bleakgrey";
diff --git a/pkgs/applications/networking/transporter/default.nix b/pkgs/applications/networking/transporter/default.nix
index 68cca597c375..08a6b07418f4 100644
--- a/pkgs/applications/networking/transporter/default.nix
+++ b/pkgs/applications/networking/transporter/default.nix
@@ -15,11 +15,9 @@
 , magic-wormhole
 , wrapGAppsHook }:
 
-let
+stdenv.mkDerivation rec {
   pname = "Transporter";
   version = "1.3.3";
-in stdenv.mkDerivation rec {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "bleakgrey";
diff --git a/pkgs/development/interpreters/love/0.10.nix b/pkgs/development/interpreters/love/0.10.nix
index 6f8996d5110e..b4b77c0a2a54 100644
--- a/pkgs/development/interpreters/love/0.10.nix
+++ b/pkgs/development/interpreters/love/0.10.nix
@@ -3,13 +3,10 @@
   libtheora, which, autoconf, automake, libtool
 }:
 
-let
+stdenv.mkDerivation rec {
   pname = "love";
   version = "0.10.2";
-in
 
-stdenv.mkDerivation rec {
-  inherit pname version;
   src = fetchFromBitbucket {
     owner = "rude";
     repo = "love";
diff --git a/pkgs/development/interpreters/love/11.1.nix b/pkgs/development/interpreters/love/11.1.nix
index eadb5185dfa8..716472b3576b 100644
--- a/pkgs/development/interpreters/love/11.1.nix
+++ b/pkgs/development/interpreters/love/11.1.nix
@@ -3,13 +3,10 @@
   libtheora, which, autoconf, automake, libtool
 }:
 
-let
+stdenv.mkDerivation rec {
   pname = "love";
   version = "11.1";
-in
 
-stdenv.mkDerivation rec {
-  inherit pname version;
   src = fetchFromBitbucket {
     owner = "rude";
     repo = "love";
diff --git a/pkgs/development/libraries/cxxtest/default.nix b/pkgs/development/libraries/cxxtest/default.nix
index 5e5f48526bfa..5405b3624658 100644
--- a/pkgs/development/libraries/cxxtest/default.nix
+++ b/pkgs/development/libraries/cxxtest/default.nix
@@ -1,10 +1,8 @@
 { stdenv, fetchFromGitHub, python2Packages}:
 
-let
-  pname = "cxxtest";
+python2Packages.buildPythonApplication rec {
   version = "4.4";
-in python2Packages.buildPythonApplication rec {
-  inherit pname version;
+  pname = "cxxtest";
 
   src = fetchFromGitHub {
     owner = "CxxTest";
diff --git a/pkgs/development/libraries/libcloudproviders/default.nix b/pkgs/development/libraries/libcloudproviders/default.nix
index c42ea7fdb316..91edee14231c 100644
--- a/pkgs/development/libraries/libcloudproviders/default.nix
+++ b/pkgs/development/libraries/libcloudproviders/default.nix
@@ -2,11 +2,9 @@
 
 # TODO: Add installed tests once https://gitlab.gnome.org/Incubator/libcloudproviders/issues/4 is fixed
 
-let
+stdenv.mkDerivation rec {
   pname = "libcloudproviders";
   version = "0.2.5";
-in stdenv.mkDerivation rec {
-  inherit pname version;
 
   src = fetchurl {
     url = "https://gitlab.gnome.org/Incubator/${pname}/repository/archive.tar.gz?ref=${version}";
diff --git a/pkgs/development/libraries/mypaint-brushes/default.nix b/pkgs/development/libraries/mypaint-brushes/default.nix
index 69a203024c29..25cbd3043ef0 100644
--- a/pkgs/development/libraries/mypaint-brushes/default.nix
+++ b/pkgs/development/libraries/mypaint-brushes/default.nix
@@ -1,10 +1,8 @@
 {stdenv, fetchpatch, autoconf, automake, fetchFromGitHub, pkgconfig}:
 
-let
+stdenv.mkDerivation rec {
   pname = "mypaint-brushes";
   version = "1.3.0";
-in stdenv.mkDerivation rec {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "Jehan";
diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index c69232892fa9..74582f8b087b 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -7,15 +7,12 @@ with stdenv.lib;
 
 assert elem variant [ null "cpp" "pcre16" "pcre32" ];
 
-let
+stdenv.mkDerivation rec {
   version = "8.42";
   pname = if (variant == null) then "pcre"
     else  if (variant == "cpp") then "pcre-cpp"
     else  variant;
 
-in stdenv.mkDerivation rec {
-  inherit pname version;
-
   src = fetchurl {
     url = "https://ftp.pcre.org/pub/pcre/pcre-${version}.tar.bz2";
     sha256 = "00ckpzlgyr16bnqx8fawa3afjgqxw5yxgs2l081vw23qi1y4pl1c";
diff --git a/pkgs/development/ocaml-modules/expat/0.9.nix b/pkgs/development/ocaml-modules/expat/0.9.nix
index 5cb91520795c..feaa1e08f958 100644
--- a/pkgs/development/ocaml-modules/expat/0.9.nix
+++ b/pkgs/development/ocaml-modules/expat/0.9.nix
@@ -1,16 +1,14 @@
 {stdenv, fetchurl, ocaml, findlib, ounit, expat}:
 
 let
-  pname = "ocaml-expat";
   testcase = fetchurl {
     url = "http://www.w3.org/TR/1998/REC-xml-19980210.xml";
     sha256 = "00a3gsfvlkdhmcbziqhvpvy1zmcgbcihfqwcvl6ay03zf7gvw0k1";
   };
-
 in
 
 stdenv.mkDerivation rec {
-  inherit pname version;
+  pname = "ocaml-expat";
   version = "0.9.1";
 
   src = fetchurl {
diff --git a/pkgs/development/python-modules/pyside/generatorrunner.nix b/pkgs/development/python-modules/pyside/generatorrunner.nix
index 969ab887f850..c13a17ff0cdc 100644
--- a/pkgs/development/python-modules/pyside/generatorrunner.nix
+++ b/pkgs/development/python-modules/pyside/generatorrunner.nix
@@ -3,10 +3,9 @@
 # This derivation does not provide any Python module and should therefore be called via `all-packages.nix`.
 let
   pythonEnv = python2.withPackages(ps: with ps; [ sphinx ]);
+in stdenv.mkDerivation rec {
   pname = "pyside-generatorrunner";
   version = "0.6.16";
-in stdenv.mkDerivation rec {
-  inherit pname version;
 
   src = fetchurl {
     url = "https://github.com/PySide/Generatorrunner/archive/0.6.16.tar.gz";
diff --git a/pkgs/games/90secondportraits/default.nix b/pkgs/games/90secondportraits/default.nix
index 2dcbeb8dfe4f..1ea9f939e2e6 100644
--- a/pkgs/games/90secondportraits/default.nix
+++ b/pkgs/games/90secondportraits/default.nix
@@ -2,7 +2,6 @@
 
 let
   pname = "90secondportraits";
-  version = "1.01b";
 
   icon = fetchurl {
     url = "http://tangramgames.dk/img/thumb/90secondportraits.png";
@@ -22,7 +21,8 @@ let
 in
 
 stdenv.mkDerivation rec {
-  inherit pname version;
+  inherit pname;
+  version = "1.01b";
 
   src = fetchurl {
     url = "https://github.com/SimonLarsen/90-Second-Portraits/releases/download/${version}/${pname}-${version}.love";
diff --git a/pkgs/games/duckmarines/default.nix b/pkgs/games/duckmarines/default.nix
index 087ee75a8105..ca80c0c07d88 100644
--- a/pkgs/games/duckmarines/default.nix
+++ b/pkgs/games/duckmarines/default.nix
@@ -2,7 +2,6 @@
 
 let
   pname = "duckmarines";
-  version = "1.0c";
 
   icon = fetchurl {
     url = "http://tangramgames.dk/img/thumb/duckmarines.png";
@@ -22,7 +21,8 @@ let
 in
 
 stdenv.mkDerivation rec {
-  inherit pname version;
+  inherit pname;
+  version = "1.0c";
 
   src = fetchurl {
     url = "https://github.com/SimonLarsen/${pname}/releases/download/v${version}/${pname}-1.0-love.zip";
diff --git a/pkgs/games/mrrescue/default.nix b/pkgs/games/mrrescue/default.nix
index 7f19402595e8..fb816799f617 100644
--- a/pkgs/games/mrrescue/default.nix
+++ b/pkgs/games/mrrescue/default.nix
@@ -2,7 +2,6 @@
 
 let
   pname = "mrrescue";
-  version = "1.02d";
 
   icon = fetchurl {
     url = "http://tangramgames.dk/img/thumb/mrrescue.png";
@@ -13,16 +12,18 @@ let
     name = "mrrescue";
     exec = "${pname}";
     icon = "${icon}";
-    comment = "Arcade-style fire fighting game"; 
+    comment = "Arcade-style fire fighting game";
     desktopName = "Mr. Rescue";
     genericName = "mrrescue";
     categories = "Game;";
   };
 
-in 
+in
 
 stdenv.mkDerivation rec {
-  inherit pname version;
+  inherit pname;
+
+  version = "1.02d";
 
   src = fetchurl {
     url = "https://github.com/SimonLarsen/${pname}/releases/download/v${version}/${pname}-${version}.love";
diff --git a/pkgs/games/orthorobot/default.nix b/pkgs/games/orthorobot/default.nix
index d64214ff213a..4d58930883ee 100644
--- a/pkgs/games/orthorobot/default.nix
+++ b/pkgs/games/orthorobot/default.nix
@@ -2,7 +2,6 @@
 
 let
   pname = "orthorobot";
-  version = "1.1.1";
 
   icon = fetchurl {
     url = "http://stabyourself.net/images/screenshots/orthorobot-5.png";
@@ -22,7 +21,8 @@ let
 in
 
 stdenv.mkDerivation rec {
-  inherit pname version;
+  inherit pname;
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "Stabyourself";
diff --git a/pkgs/games/rimshot/default.nix b/pkgs/games/rimshot/default.nix
index 74e26f00a86c..1beb4d0bdebc 100644
--- a/pkgs/games/rimshot/default.nix
+++ b/pkgs/games/rimshot/default.nix
@@ -2,7 +2,6 @@
 
 let
   pname = "rimshot";
-  version = "1.0";
 
   icon = fetchurl {
     url = "http://stabyourself.net/images/screenshots/rimshot-2.png";
@@ -22,7 +21,8 @@ let
 in
 
 stdenv.mkDerivation rec {
-  inherit pname version;
+  inherit pname;
+  version = "1.0";
 
   src = fetchurl {
     url = "http://stabyourself.net/dl.php?file=${pname}/${pname}-source.zip";
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
 
   unpackPhase = ''
     unzip -j $src
-  '';  
+  '';
 
   installPhase =
   ''
diff --git a/pkgs/games/sienna/default.nix b/pkgs/games/sienna/default.nix
index 791b9e6a030c..339dc224f394 100644
--- a/pkgs/games/sienna/default.nix
+++ b/pkgs/games/sienna/default.nix
@@ -2,7 +2,6 @@
 
 let
   pname = "sienna";
-  version = "1.0c";
 
   icon = fetchurl {
     url = "http://tangramgames.dk/img/thumb/sienna.png";
@@ -13,7 +12,7 @@ let
     name = "sienna";
     exec = "${pname}";
     icon = "${icon}";
-    comment = "Fast-paced one button platformer"; 
+    comment = "Fast-paced one button platformer";
     desktopName = "Sienna";
     genericName = "sienna";
     categories = "Game;";
@@ -22,7 +21,8 @@ let
 in
 
 stdenv.mkDerivation rec {
-  inherit pname version;
+  inherit pname;
+  version = "1.0c";
 
   src = fetchurl {
     url = "https://github.com/SimonLarsen/${pname}/releases/download/v${version}/${pname}-${version}.love";
diff --git a/pkgs/games/vapor/default.nix b/pkgs/games/vapor/default.nix
index e3ce9d0468f6..a65fc5d1eee2 100644
--- a/pkgs/games/vapor/default.nix
+++ b/pkgs/games/vapor/default.nix
@@ -2,7 +2,6 @@
 
 let
   pname = "vapor";
-  version = "0.2.3";
   commitid = "dbf509f";
 
   icon = fetchurl {
@@ -14,16 +13,17 @@ let
     name = "Vapor";
     exec = "${pname}";
     icon = "${icon}";
-    comment = "LÖVE Distribution Client"; 
+    comment = "LÖVE Distribution Client";
     desktopName = "Vapor";
     genericName = "vapor";
     categories = "Game;";
   };
 
-in 
+in
 
 stdenv.mkDerivation rec {
-  inherit pname version;
+  inherit pname;
+  version = "0.2.3";
 
   src = fetchurl {
     url =
diff --git a/pkgs/tools/backup/lvmsync/default.nix b/pkgs/tools/backup/lvmsync/default.nix
index b5d1cf36b567..8bcec9802974 100644
--- a/pkgs/tools/backup/lvmsync/default.nix
+++ b/pkgs/tools/backup/lvmsync/default.nix
@@ -1,14 +1,9 @@
 { stdenv, bundlerEnv, ruby, makeWrapper }:
 
-let
-
+stdenv.mkDerivation rec {
   pname = "lvmsync";
   version = (import ./gemset.nix)."${pname}".version;
 
-in stdenv.mkDerivation rec {
-
-  inherit pname version;
-
   env = bundlerEnv {
     name = "${pname}-${version}-gems";
     ruby = ruby;
diff --git a/pkgs/tools/misc/peruse/default.nix b/pkgs/tools/misc/peruse/default.nix
index e75070f6a2f0..465b0337d548 100644
--- a/pkgs/tools/misc/peruse/default.nix
+++ b/pkgs/tools/misc/peruse/default.nix
@@ -4,13 +4,10 @@
   baloo, karchive, kconfig, kcrash, kfilemetadata, kinit, kirigami2, knewstuff, plasma-framework
 }:
 
-let
+mkDerivation rec {
   pname = "peruse";
   version = "1.2.20180816";
 
-in mkDerivation rec {
-  inherit pname version;
-
   # The last formal release from 2016 uses kirigami1 which is deprecated
   src = fetchFromGitHub {
     owner  = "KDE";
diff --git a/pkgs/tools/networking/tlspool/default.nix b/pkgs/tools/networking/tlspool/default.nix
index 926d4a864b45..04ac4842427a 100644
--- a/pkgs/tools/networking/tlspool/default.nix
+++ b/pkgs/tools/networking/tlspool/default.nix
@@ -4,13 +4,10 @@
 , softhsm
 }:
 
-let
+stdenv.mkDerivation rec {
   pname = "tlspool";
   version = "20180227";
-in
 
-stdenv.mkDerivation rec {
-  inherit pname version;
   src = fetchFromGitHub {
     owner = "arpa2";
     repo = "tlspool";
diff --git a/pkgs/tools/security/krunner-pass/default.nix b/pkgs/tools/security/krunner-pass/default.nix
index 5f01f486c456..64141094d541 100644
--- a/pkgs/tools/security/krunner-pass/default.nix
+++ b/pkgs/tools/security/krunner-pass/default.nix
@@ -4,12 +4,9 @@
 
   pass, pass-otp ? null, krunner,
 }:
-let
+mkDerivation rec {
   pname = "krunner-pass";
   version = "1.3.0";
-in
-mkDerivation rec {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "akermu";
diff --git a/pkgs/tools/system/ps_mem/default.nix b/pkgs/tools/system/ps_mem/default.nix
index 7f2cf82cadd9..b91b43de2ee7 100644
--- a/pkgs/tools/system/ps_mem/default.nix
+++ b/pkgs/tools/system/ps_mem/default.nix
@@ -1,10 +1,8 @@
 { stdenv, pythonPackages, fetchFromGitHub }:
 
-let
+pythonPackages.buildPythonApplication rec {
   version = "3.9";
   pname = "ps_mem";
-in pythonPackages.buildPythonApplication rec {
-  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "pixelb";
