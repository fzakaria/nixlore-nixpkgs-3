From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] check-meta: unify meta.licenses attribute type
Date: Sat, 17 Mar 2018 15:20:14 +0000
Message-ID: <37252.patch.7435fa2ec71a@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252/commits/7435fa2ec71aa20160cf14e713596b8c24c0e267
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The meta type is changed to either a string, a license or a list of licenses,
where license is an attrset with required `fullName`, `shortName` and `free`
fields, and two optional fields.

Every package that does not conform to this union type is fixed; I noticed that
only a few packages used `list of strings`, so I corrected them and removed the
alternative.
---
 lib/licenses.nix                                  |  2 +-
 lib/tests/types-simple.nix                        |  2 ++
 pkgs/applications/misc/yate/default.nix           |  2 +-
 .../networking/browsers/firefox-bin/default.nix   |  3 +--
 .../instant-messengers/teamspeak/client.nix       |  1 +
 .../mailreaders/thunderbird-bin/default.nix       |  2 ++
 .../science/biology/diamond/default.nix           |  2 ++
 .../science/chemistry/molden/default.nix          |  1 +
 .../science/electronics/ngspice/default.nix       |  2 +-
 pkgs/data/fonts/tewi/default.nix                  |  2 ++
 pkgs/desktops/maxx/default.nix                    |  1 +
 pkgs/development/libraries/goocanvas/default.nix  |  4 ++--
 pkgs/development/libraries/mpich2/default.nix     |  2 ++
 .../tools/build-managers/buildbot/plugins.nix     |  2 +-
 pkgs/os-specific/linux/beegfs/default.nix         |  1 +
 pkgs/servers/firebird/default.nix                 | 15 ++++++++++++++-
 pkgs/stdenv/generic/check-meta.nix                | 15 ++++++++++++++-
 pkgs/tools/misc/sl/default.nix                    |  1 +
 pkgs/tools/networking/p2p/tahoe-lafs/default.nix  |  8 +++++++-
 pkgs/top-level/python-packages.nix                |  4 ++--
 20 files changed, 59 insertions(+), 13 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index ba575c27052d..3cb0397f55d1 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -7,7 +7,7 @@ let
 
 in
 
-lib.mapAttrs (n: v: v // { shortName = n; }) rec {
+lib.mapAttrs (n: v: v // { shortName = n; free = v.free or true; }) rec {
   /* License identifiers from spdx.org where possible.
    * If you cannot find your license here, then look for a similar license or
    * add it to this list. The URL mentioned above is a good source for inspiration.
diff --git a/lib/tests/types-simple.nix b/lib/tests/types-simple.nix
index 50bd67804745..b19feee681e4 100644
--- a/lib/tests/types-simple.nix
+++ b/lib/tests/types-simple.nix
@@ -149,6 +149,8 @@ in lib.runTests {
   testUnionWrongType = test (union [ int string ]) true
     (err (union [ int string ]) true);
   testUnionOne = test (union [ int ]) 23 ok;
+  testUnionSimilar = test (union [ (list string) (attrs string) ])
+    { foo = "string"; } ok;
 
 
   testDefaultsUnit = testDef unit {};
diff --git a/pkgs/applications/misc/yate/default.nix b/pkgs/applications/misc/yate/default.nix
index 61c7b11f2084..a5fb841b910c 100644
--- a/pkgs/applications/misc/yate/default.nix
+++ b/pkgs/applications/misc/yate/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     homepage = http://yate.null.ro/;
     # Yate's license is GPL with an exception for linking with
     # OpenH323 and PWlib (licensed under MPL).
-    license = ["GPL" "MPL"];
+    license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.marcweber ];
     platforms = [ "i686-linux" "x86_64-linux" ];
   };
diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index 3a6dd626ac69..d67db19d2f11 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -184,8 +184,7 @@ stdenv.mkDerivation {
   meta = with stdenv.lib; {
     description = "Mozilla Firefox, free web browser (binary package)";
     homepage = http://www.mozilla.org/firefox/;
-    license = {
-      free = false;
+    license = licenses.unfree // {
       url = http://www.mozilla.org/en-US/foundation/trademarks/policy/;
     };
     platforms = builtins.attrNames mozillaPlatforms;
diff --git a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
index ea2030e964b9..e37c14112cb3 100644
--- a/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
+++ b/pkgs/applications/networking/instant-messengers/teamspeak/client.nix
@@ -102,6 +102,7 @@ stdenv.mkDerivation rec {
     description = "The TeamSpeak voice communication tool";
     homepage = http://teamspeak.com/;
     license = {
+      shortName = "teamspeak-client-license";
       fullName = "Teamspeak client license";
       url = http://sales.teamspeakusa.com/licensing.php;
       free = false;
diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
index 9dbc99cac7d0..6f9b8e6a37d0 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/default.nix
@@ -171,6 +171,8 @@ stdenv.mkDerivation {
     description = "Mozilla Thunderbird, a full-featured email client (binary package)";
     homepage = http://www.mozilla.org/thunderbird/;
     license = {
+      shortName = "thunderbird-binary-license";
+      fullName = "Thunderbird Binary License Unfree";
       free = false;
       url = http://www.mozilla.org/en-US/foundation/trademarks/policy/;
     };
diff --git a/pkgs/applications/science/biology/diamond/default.nix b/pkgs/applications/science/biology/diamond/default.nix
index a45e5df2f528..36ed85e1c6ba 100644
--- a/pkgs/applications/science/biology/diamond/default.nix
+++ b/pkgs/applications/science/biology/diamond/default.nix
@@ -34,7 +34,9 @@ stdenv.mkDerivation rec {
     homepage = https://github.com/bbuchfink/diamond;
     license = {
       fullName = "University of Tuebingen, Benjamin Buchfink";
+      shortName = "uni-tuebingen-buchfink";
       url = https://raw.githubusercontent.com/bbuchfink/diamond/master/src/COPYING;
+      free = false;
     };
     maintainers = [ maintainers.metabar ];
   };
diff --git a/pkgs/applications/science/chemistry/molden/default.nix b/pkgs/applications/science/chemistry/molden/default.nix
index 1472b4b2af9e..021e15ecc7ea 100644
--- a/pkgs/applications/science/chemistry/molden/default.nix
+++ b/pkgs/applications/science/chemistry/molden/default.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
      description = "Display and manipulate molecular structures";
      homepage = http://www.cmbi.ru.nl/molden/;
      license = {
+       shortName = "molden-unfree";
        fullName = "Free for academic/non-profit use";
        url = http://www.cmbi.ru.nl/molden/CopyRight.html;
        free = false;
diff --git a/pkgs/applications/science/electronics/ngspice/default.nix b/pkgs/applications/science/electronics/ngspice/default.nix
index 114a2eea85f5..0935602ff0de 100644
--- a/pkgs/applications/science/electronics/ngspice/default.nix
+++ b/pkgs/applications/science/electronics/ngspice/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation {
   meta = with stdenv.lib; {
     description = "The Next Generation Spice (Electronic Circuit Simulator)";
     homepage = http://ngspice.sourceforge.net;
-    license = with licenses; [ "BSD" gpl2 ];
+    license = with licenses; [ bsd3 gpl2 ];
     maintainers = with maintainers; [ viric rongcuid ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/data/fonts/tewi/default.nix b/pkgs/data/fonts/tewi/default.nix
index 32d859bf53bd..3f9a1f566895 100644
--- a/pkgs/data/fonts/tewi/default.nix
+++ b/pkgs/data/fonts/tewi/default.nix
@@ -42,8 +42,10 @@ stdenv.mkDerivation rec {
     '';
     homepage = https://github.com/lucy/tewi-font;
     license = {
+      shortName = "gpl3-with-font-exception";
       fullName = "GNU General Public License with a font exception";
       url = "https://www.gnu.org/licenses/gpl-faq.html#FontException";
+      free = true;
     };
     maintainers = [ maintainers.fro_ozen ];
     platforms = platforms.unix;
diff --git a/pkgs/desktops/maxx/default.nix b/pkgs/desktops/maxx/default.nix
index 69d16c9b20a1..d9007e80bd87 100644
--- a/pkgs/desktops/maxx/default.nix
+++ b/pkgs/desktops/maxx/default.nix
@@ -83,6 +83,7 @@ in stdenv.mkDerivation {
     description = "A replica of IRIX Interactive Desktop";
     homepage = http://www.maxxinteractive.com;
     license = {
+      shortName = "maxx-interactive-desktop-linux-agreement";
       fullName = "The MaXX Interactive Desktop for Linux License Agreement";
       url = http://www.maxxinteractive.com/site/?page_id=97;
       free = false; # redistribution is only allowed to *some* hardware, etc.
diff --git a/pkgs/development/libraries/goocanvas/default.nix b/pkgs/development/libraries/goocanvas/default.nix
index 0f9b3f85fcd8..d4053624af8c 100644
--- a/pkgs/development/libraries/goocanvas/default.nix
+++ b/pkgs/development/libraries/goocanvas/default.nix
@@ -13,10 +13,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkgconfig ];
   buildInputs = [ gtk2 cairo glib ];
 
-  meta = { 
+  meta = {
     description = "Canvas widget for GTK+ based on the the Cairo 2D library";
     homepage = http://goocanvas.sourceforge.net/;
-    license = ["GPL" "LGPL"];
+    license = with stdenv.lib.licenses; [ gpl2 lgpl2 ];
     platforms = stdenv.lib.platforms.unix;
   };
 }
diff --git a/pkgs/development/libraries/mpich2/default.nix b/pkgs/development/libraries/mpich2/default.nix
index 4b8e2b651e45..f3589b4fed89 100644
--- a/pkgs/development/libraries/mpich2/default.nix
+++ b/pkgs/development/libraries/mpich2/default.nix
@@ -39,8 +39,10 @@ stdenv.mkDerivation  rec {
     '';
     homepage = http://www.mcs.anl.gov/mpi/mpich2/;
     license = {
+      shortName = "mpich-license-permissive";
       url = http://git.mpich.org/mpich.git/blob/a385d6d0d55e83c3709ae851967ce613e892cd21:/COPYRIGHT;
       fullName = "MPICH license (permissive)";
+      free = false;
     };
     maintainers = [ maintainers.markuskowa ];
     platforms = platforms.unix;
diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
index 1d1b963df993..35c8ed8c71cd 100644
--- a/pkgs/development/tools/build-managers/buildbot/plugins.nix
+++ b/pkgs/development/tools/build-managers/buildbot/plugins.nix
@@ -97,7 +97,7 @@
     meta = with stdenv.lib; {
       homepage = http://buildbot.net/;
       description = "Buildbot WSGI dashboards Plugin";
-      maintainers = with maintainers; [ akazakov ];
+      maintainers = with maintainers; [ ];
       license = licenses.gpl2;
     };
   };
diff --git a/pkgs/os-specific/linux/beegfs/default.nix b/pkgs/os-specific/linux/beegfs/default.nix
index f17bc9492c1b..8949cfade0b8 100644
--- a/pkgs/os-specific/linux/beegfs/default.nix
+++ b/pkgs/os-specific/linux/beegfs/default.nix
@@ -145,6 +145,7 @@ in stdenv.mkDerivation rec {
     homepage = "https://www.beegfs.io";
     platforms = [ "i686-linux" "x86_64-linux" ];
     license = {
+      shortName = "beegfs-eula";
       fullName = "BeeGFS_EULA";
       url = "https://www.beegfs.io/docs/BeeGFS_EULA.txt";
       free = false;
diff --git a/pkgs/servers/firebird/default.nix b/pkgs/servers/firebird/default.nix
index da54936092b3..91b819408909 100644
--- a/pkgs/servers/firebird/default.nix
+++ b/pkgs/servers/firebird/default.nix
@@ -83,7 +83,20 @@ stdenv.mkDerivation rec {
   meta = {
     description = "SQL relational database management system";
     homepage = http://www.firebirdnews.org;
-    license = ["IDPL" "Interbase-1.0"];
+    license = [
+      {
+        shortName = "IDPL";
+        fullName = "Initial Developer Public License";
+        url = "https://firebirdsql.org/en/initial-developer-s-public-license-version-1-0/";
+        free = false;
+      }
+      {
+        shortName = "Interbase-1.0";
+        fullName = "InterBase Public License";
+        url = "https://firebirdsql.org/en/interbase-public-license/";
+        free = false;
+      }
+    ];
     maintainers = [stdenv.lib.maintainers.marcweber];
     platforms = stdenv.lib.platforms.linux;
   };
diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
index 7ae22a7a4030..d4dc9d0668f5 100644
--- a/pkgs/stdenv/generic/check-meta.nix
+++ b/pkgs/stdenv/generic/check-meta.nix
@@ -149,7 +149,20 @@ let
         longDescription = string;
         branch = string;
         downloadPage = string;
-        license = union [ (list string) (attrs string) (list (attrs string)) string ];
+        license =
+          let
+            licenseT = productOpt {
+              req = {
+                shortName = string;
+                fullName = string;
+                free = bool;
+              };
+              opt = {
+                spdxId = string;
+                url = string;
+              };
+            };
+          in union [ licenseT (list licenseT) string ];
         maintainers = list (productOpt {
           req = {
             name = string;
diff --git a/pkgs/tools/misc/sl/default.nix b/pkgs/tools/misc/sl/default.nix
index 7a5ceb204496..082dbcf7d1e7 100644
--- a/pkgs/tools/misc/sl/default.nix
+++ b/pkgs/tools/misc/sl/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
       shortName = "Toyoda Masashi's free software license";
       fullName = shortName;
       url = https://github.com/mtoyoda/sl/blob/master/LICENSE;
+      free = false;
     };
     description = "Steam Locomotive runs across your terminal when you type 'sl'";
     platforms = with stdenv.lib.platforms; unix;
diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
index 4bdc630efd79..cd70472f2272 100644
--- a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
+++ b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
@@ -60,7 +60,13 @@ pythonPackages.buildPythonApplication rec {
       are unavailable, malfunctioning, or malicious.
     '';
     homepage = http://tahoe-lafs.org/;
-    license = [ lib.licenses.gpl2Plus /* or */ "TGPPLv1+" ];
+    license = [
+      lib.licenses.gpl2Plus /* or */
+      { shortName = "TGPPLv1+";
+        fullName = "Transitive Grace Period Public Licence v. 1.0 or later";
+        url = "https://github.com/zooko/tgppl/blob/master/COPYING.TGPPL-v1.rst";
+        free = false; }
+    ];
     maintainers = with lib.maintainers; [ MostAwesomeDude ];
     platforms = lib.platforms.gnu;  # arbitrary choice
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8e4da97d3d43..1f4cf2ab4b06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10381,10 +10381,10 @@ in {
       license = with licenses; [
         asl20
         # third-party program licenses (embedded in the sources)
-        "LGPL" # Crystal_Clear
+        lgpl2Plus # Crystal_Clear
         free # dns
         asl20 # graphy
-        "BSD" # jinja2
+        bsd3 # jinja2
       ];
       longDescription = ''
         It hunts down the fastest DNS servers available for your computer to
