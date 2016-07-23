From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] group all magnetophon DSP under magnetophonDSP
Date: Sat, 23 Jul 2016 19:42:23 +0000
Message-ID: <17215.patch.b04a64011645@nixpkgs.nixlore.dev>
In-Reply-To: <17215@nixpkgs.nixlore.dev>
References: <17215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17215/commits/b04a64011645c38afa489c0f354d5b1f025091b7
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../audio/lowShelfComp/default.nix            | 10 ++---
 .../audio/pluginUtils/default.nix             |  4 +-
 pkgs/top-level/all-packages.nix               | 37 ++++++++-----------
 3 files changed, 23 insertions(+), 28 deletions(-)

diff --git a/pkgs/applications/audio/lowShelfComp/default.nix b/pkgs/applications/audio/lowShelfComp/default.nix
index f50edff0c069..79098f9d5aeb 100644
--- a/pkgs/applications/audio/lowShelfComp/default.nix
+++ b/pkgs/applications/audio/lowShelfComp/default.nix
@@ -7,16 +7,16 @@ stdenv.mkDerivation rec {
     owner = "magnetophon";
     repo = "lowShelfComp";
     rev = "V${version}";
-    sha256 = "0ip1rbvi91psvxvw49d90ljvhbh0b0lsjlpn0shp6w6if8izrlgv";
+    sha256 = "0ap81h0aj7nqpsfsy3m7fnrx8i8msjlv7v4ywqalnbjw0q4bixri";
   };
 
   buildInputs = [ faust2jaqt faust2lv2gui ];
 
   buildPhase = ''
-    faust2jaqt -vec -time -t 99999 lowShelfComp.dsp
-    faust2lv2 -vec -time -gui -t 99999 lowShelfComp.dsp
-    faust2jaqt -vec -time -t 99999 lowShelfCompMono.dsp
-    faust2lv2 -vec -time -gui -t 99999 lowShelfCompMono.dsp
+    faust2jaqt -vec -double -time -t 99999 lowShelfComp.dsp
+    faust2lv2 -vec -double -time -gui -t 99999 lowShelfComp.dsp
+    faust2jaqt -vec -double -time -t 99999 lowShelfCompMono.dsp
+    faust2lv2 -vec -double -time -gui -t 99999 lowShelfCompMono.dsp
   '';
 
   installPhase = ''
diff --git a/pkgs/applications/audio/pluginUtils/default.nix b/pkgs/applications/audio/pluginUtils/default.nix
index 80334154524c..3a922905e268 100644
--- a/pkgs/applications/audio/pluginUtils/default.nix
+++ b/pkgs/applications/audio/pluginUtils/default.nix
@@ -15,9 +15,9 @@ stdenv.mkDerivation rec {
   buildPhase = ''
     for f in *.dsp
       do
-    	  echo "Building lv2 for $f"
+        echo "Building lv2 for $f"
         faust2lv2 -vec -time -gui -t 99999 "$f"
-    	  echo "Building jack standalone for $f"
+        echo "Building jack standalone for $f"
         faust2jaqt -vec -time -t 99999 "$f"
       done
   '';
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29fe48c4d66a..6e3d8c10ae25 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6400,9 +6400,9 @@ in
   gob2 = callPackage ../development/tools/misc/gob2 { };
 
   gocd-agent = callPackage ../development/tools/continuous-integration/gocd-agent { };
-  
+
   gocd-server = callPackage ../development/tools/continuous-integration/gocd-server { };
-  
+
   gotty = callPackage ../servers/gotty { };
 
   gradleGen = callPackage ../development/tools/build-managers/gradle { };
@@ -12415,8 +12415,6 @@ in
     amdappsdk = amdappsdk28;
   };
 
-  CharacterCompressor = callPackage ../applications/audio/CharacterCompressor { };
-
   chatzilla = callPackage ../applications/networking/irc/chatzilla { };
 
   chirp = callPackage ../applications/misc/chirp {
@@ -12464,14 +12462,10 @@ in
 
   communi = qt5.callPackage ../applications/networking/irc/communi { };
 
-  CompBus = callPackage ../applications/audio/CompBus { };
-
   compiz = callPackage ../applications/window-managers/compiz {
     inherit (gnome) GConf ORBit2 metacity;
   };
 
-  constant-detune-chorus = callPackage ../applications/audio/constant-detune-chorus { };
-
   copyq = callPackage ../applications/misc/copyq { };
 
   coriander = callPackage ../applications/video/coriander {
@@ -13588,8 +13582,6 @@ in
 
   caps = callPackage ../applications/audio/caps { };
 
-  LazyLimiter = callPackage ../applications/audio/LazyLimiter { };
-
   lastwatch = callPackage ../applications/audio/lastwatch { };
 
   lastfmsubmitd = callPackage ../applications/audio/lastfmsubmitd { };
@@ -13693,8 +13685,6 @@ in
 
   lmms = callPackage ../applications/audio/lmms { };
 
-  lowShelfComp = callPackage ../applications/audio/lowShelfComp { };
-
   loxodo = callPackage ../applications/misc/loxodo { };
 
   lrzsz = callPackage ../tools/misc/lrzsz { };
@@ -13726,6 +13716,20 @@ in
 
   lyx = callPackage ../applications/misc/lyx { };
 
+
+  magnetophonDSP = {
+    CharacterCompressor = callPackage ../applications/audio/CharacterCompressor { };
+    CompBus = callPackage ../applications/audio/CompBus { };
+    LazyLimiter = callPackage ../applications/audio/LazyLimiter { };
+    MBdistortion = callPackage ../applications/audio/MBdistortion { };
+    RhythmDelay = callPackage ../applications/audio/RhythmDelay { };
+    VoiceOfFaust = callPackage ../applications/audio/VoiceOfFaust { };
+    constant-detune-chorus = callPackage ../applications/audio/constant-detune-chorus { };
+    faustCompressors =  callPackage ../applications/audio/faustCompressors { };
+    lowShelfComp = callPackage ../applications/audio/lowShelfComp  { };
+    pluginUtils = callPackage ../applications/audio/pluginUtils  { };
+  };
+
   makeself = callPackage ../applications/misc/makeself { };
 
   marathon = callPackage ../applications/networking/cluster/marathon { };
@@ -13734,7 +13738,6 @@ in
 
   matchbox = callPackage ../applications/window-managers/matchbox { };
 
-  MBdistortion = callPackage ../applications/audio/MBdistortion { };
 
   mcpp = callPackage ../development/compilers/mcpp { };
 
@@ -13974,8 +13977,6 @@ in
      stdenv = stdenv_32bit;
   };
 
-  pluginUtils = callPackage ../applications/audio/pluginUtils { };
-
   shotcut = qt5.callPackage ../applications/video/shotcut { };
 
   smplayer = qt5.callPackage ../applications/video/smplayer { };
@@ -14380,8 +14381,6 @@ in
 
   retroshare06 = lowPrio (callPackage ../applications/networking/p2p/retroshare/0.6.nix { });
 
-  RhythmDelay = callPackage ../applications/audio/RhythmDelay { };
-
   ricochet = qt55.callPackage ../applications/networking/instant-messengers/ricochet { };
 
   rkt = callPackage ../applications/virtualization/rkt { };
@@ -14986,8 +14985,6 @@ in
 
   vnstat = callPackage ../applications/networking/vnstat { };
 
-  VoiceOfFaust = callPackage ../applications/audio/VoiceOfFaust { };
-
   vorbis-tools = callPackage ../applications/audio/vorbis-tools { };
 
   vscode = callPackage ../applications/editors/vscode { };
@@ -16981,8 +16978,6 @@ in
 
   faust2lv2gui = callPackage ../applications/audio/faust/faust2lv2gui.nix { };
 
-  faustCompressors =  callPackage ../applications/audio/faustCompressors { };
-
   fceux = callPackage ../misc/emulators/fceux { };
 
   foldingathome = callPackage ../misc/foldingathome { };
