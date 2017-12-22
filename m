From: "Bert Moens" <bert.moens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] speechd: add rhvoice support
Date: Fri, 22 Dec 2017 14:45:14 +0000
Message-ID: <32979.patch.6709b92531df@nixpkgs.nixlore.dev>
In-Reply-To: <32979@nixpkgs.nixlore.dev>
References: <32979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32979/commits/6709b92531df42d1b8a673d5aeb486ca342e88bf
X-GitHub-Login: berce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/speechd/add_rhvoice_module.patch | 12 ++++++++++++
 pkgs/development/libraries/speechd/default.nix | 14 ++++++++++++--
 .../speechd/set_nix_defaultModule.patch        | 18 ++++++++++++++++++
 3 files changed, 42 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/speechd/add_rhvoice_module.patch
 create mode 100644 pkgs/development/libraries/speechd/set_nix_defaultModule.patch

diff --git a/pkgs/development/libraries/speechd/add_rhvoice_module.patch b/pkgs/development/libraries/speechd/add_rhvoice_module.patch
new file mode 100644
index 000000000000..54f86c4939e4
--- /dev/null
+++ b/pkgs/development/libraries/speechd/add_rhvoice_module.patch
@@ -0,0 +1,12 @@
+diff --git a/config/speechd.conf b/config/speechd.conf
+index 140de3a..5fdfc32 100644
+--- a/config/speechd.conf
++++ b/config/speechd.conf
+@@ -212,6 +212,7 @@ DefaultVolume 100
+ 
+ #AddModule "espeak"       "sd_espeak"   "espeak.conf"
+ #AddModule "espeak-ng"    "sd_espeak-ng" "espeak-ng.conf"
++AddModule "rhvoice"      "sd_rhvoice"   "RHVoice.conf"
+ #AddModule "festival"     "sd_festival"  "festival.conf"
+ #AddModule "flite"        "sd_flite"     "flite.conf"
+ #AddModule "ivona"	 "sd_ivona"    "ivona.conf"
diff --git a/pkgs/development/libraries/speechd/default.nix b/pkgs/development/libraries/speechd/default.nix
index b27fd0843bc0..b86ac7bfecd3 100644
--- a/pkgs/development/libraries/speechd/default.nix
+++ b/pkgs/development/libraries/speechd/default.nix
@@ -9,7 +9,8 @@
 # , withFestival ? false, festival-freebsoft-utils
 , withEspeak ? true, espeak, sonic, pcaudiolib
 , withPico ? true, svox
-# , withIvona ? false, libdumbtts
+#, withIvona ? false # TODO: , libdumbtts
+, withRhvoice ? true, rhvoice
 }:
 
 let
@@ -24,6 +25,8 @@ let
       "pico"
     else if withFlite then
       "flite"
+    else if withRhvoice then
+      "rhvoice"
     else
       throw "You need to enable at least one output module.";
 in stdenv.mkDerivation rec {
@@ -41,6 +44,7 @@ in stdenv.mkDerivation rec {
     ++ optionals withEspeak [ espeak sonic pcaudiolib ]
     ++ optional withFlite flite
     ++ optional withPico svox
+    ++ optional withRhvoice rhvoice
     # TODO: add flint/festival support with festival-freebsoft-utils package
     # ++ optional withFestival festival-freebsoft-utils
     # TODO: add Ivona support with libdumbtts package
@@ -62,9 +66,15 @@ in stdenv.mkDerivation rec {
     # ++ optional withIvona "--with-ivona"
   ;
 
+  patches = [ ./add_rhvoice_module.patch ./set_nix_defaultModule.patch ];
+
   postPatch = ''
-    substituteInPlace config/speechd.conf --replace "DefaultModule espeak" "DefaultModule ${selectedDefaultModule}"
+    substituteInPlace config/speechd.conf --replace "nixDefault" "${selectedDefaultModule}"
+    substituteInPlace config/speechd.conf --replace "sd_rhvoice" "${rhvoice}/bin/sd_rhvoice"
+    substituteInPlace config/speechd.conf --replace "RHVoice.conf" "${rhvoice}/etc/RHVoice/RHVoice.conf"
+    ${stdenv.lib.optionalString withPico ''
     substituteInPlace src/modules/pico.c --replace "/usr/share/pico/lang" "${svox}/share/pico/lang"
+    ''}
   '';
 
   postInstall = ''
diff --git a/pkgs/development/libraries/speechd/set_nix_defaultModule.patch b/pkgs/development/libraries/speechd/set_nix_defaultModule.patch
new file mode 100644
index 000000000000..361d7fff4908
--- /dev/null
+++ b/pkgs/development/libraries/speechd/set_nix_defaultModule.patch
@@ -0,0 +1,18 @@
+diff --git a/config/speechd.conf b/config/speechd.conf
+index 140de3a..5fdfc32 100644
+--- a/config/speechd.conf
++++ b/config/speechd.conf
+@@ -240,12 +241,12 @@ DefaultVolume 100
+ # The DefaultModule selects which output module is the default.  You
+ # must use one of the names of the modules loaded with AddModule.
+ 
+-DefaultModule espeak
++DefaultModule nixDefault
+ 
+ # The LanguageDefaultModule selects which output modules are prefered
+ # for specified languages.
+ 
+-#LanguageDefaultModule "en"  "espeak"
++#LanguageDefaultModule "en"  "nixDefault"
+ #LanguageDefaultModule "cs"  "festival"
+ #LanguageDefaultModule "es"  "festival"
