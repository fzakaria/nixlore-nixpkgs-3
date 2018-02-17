From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tree-wide: remove most uses of `src.meta.homepage`
Date: Sat, 17 Feb 2018 15:36:40 +0000
Message-ID: <35075.patch.bb57e8e7ba33@nixpkgs.nixlore.dev>
In-Reply-To: <35075@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075/commits/bb57e8e7ba33e5843eef97b728dc55e5d1a4f30d
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/ghostwriter/default.nix          | 1 -
 pkgs/applications/misc/qdirstat/default.nix                | 1 -
 pkgs/applications/misc/speedread/default.nix               | 1 -
 .../telegram/libqtelegram-aseman-edition/default.nix       | 1 -
 .../instant-messengers/telegram/telegram-qml/default.nix   | 1 -
 pkgs/applications/window-managers/orbment/bemenu.nix       | 1 -
 pkgs/applications/window-managers/velox/swc.nix            | 1 -
 pkgs/applications/window-managers/velox/wld.nix            | 1 -
 pkgs/build-support/emacs/generic.nix                       | 2 --
 pkgs/development/interpreters/pixie/dust.nix               | 1 -
 pkgs/development/libraries/hotpatch/default.nix            | 1 -
 pkgs/development/python-modules/bitcoinlib/default.nix     | 1 -
 pkgs/games/quakespasm/vulkan.nix                           | 7 +++----
 pkgs/misc/themes/kde2/default.nix                          | 1 -
 pkgs/tools/admin/certbot/default.nix                       | 1 -
 pkgs/tools/misc/zabbix-cli/default.nix                     | 1 -
 pkgs/tools/security/eschalot/default.nix                   | 1 -
 17 files changed, 3 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/editors/ghostwriter/default.nix b/pkgs/applications/editors/ghostwriter/default.nix
index 491fc0ca2a8d..3dd5cf6ea3fa 100644
--- a/pkgs/applications/editors/ghostwriter/default.nix
+++ b/pkgs/applications/editors/ghostwriter/default.nix
@@ -18,7 +18,6 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A cross-platform, aesthetic, distraction-free Markdown editor";
-    homepage = src.meta.homepage;
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [ dotlambda ];
diff --git a/pkgs/applications/misc/qdirstat/default.nix b/pkgs/applications/misc/qdirstat/default.nix
index cbbac11424ec..6c1832d3b5a3 100644
--- a/pkgs/applications/misc/qdirstat/default.nix
+++ b/pkgs/applications/misc/qdirstat/default.nix
@@ -53,7 +53,6 @@ in stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Graphical disk usage analyzer";
-    homepage = src.meta.homepage;
     license = licenses.gpl2;
     maintainers = with maintainers; [ gnidorah ];
     platforms = platforms.linux;
diff --git a/pkgs/applications/misc/speedread/default.nix b/pkgs/applications/misc/speedread/default.nix
index 180b66fda8ce..02c0c59de034 100644
--- a/pkgs/applications/misc/speedread/default.nix
+++ b/pkgs/applications/misc/speedread/default.nix
@@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
       reading points. This allows reading text at a much more rapid
       pace than usual as the eye can stay fixed on a single place.
     '';
-    homepage = src.meta.homepage;
     license = licenses.mit;
     platforms = platforms.unix;
     maintainers = [ maintainers.oxij ];
diff --git a/pkgs/applications/networking/instant-messengers/telegram/libqtelegram-aseman-edition/default.nix b/pkgs/applications/networking/instant-messengers/telegram/libqtelegram-aseman-edition/default.nix
index 49368da708e9..c55a48878a1b 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/libqtelegram-aseman-edition/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/libqtelegram-aseman-edition/default.nix
@@ -23,7 +23,6 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     version = "6.1";
     description = "A fork of libqtelegram by Aseman, using qmake";
-    homepage = src.meta.homepage;
     license = licenses.gpl3;
     maintainers = [ maintainers.Profpatsch ];
     platforms = platforms.linux;
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-qml/default.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-qml/default.nix
index 0efa7bee1d0b..c75bc7433971 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-qml/default.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-qml/default.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     version = "0.9.2";
     description = "Telegram API tools for QtQml and Qml";
-    homepage = src.meta.homepage;
     license = licenses.gpl3;
     maintainers = [ maintainers.Profpatsch ];
     platforms = platforms.linux;
diff --git a/pkgs/applications/window-managers/orbment/bemenu.nix b/pkgs/applications/window-managers/orbment/bemenu.nix
index 065b81948c2d..b346e2f3c57b 100644
--- a/pkgs/applications/window-managers/orbment/bemenu.nix
+++ b/pkgs/applications/window-managers/orbment/bemenu.nix
@@ -19,7 +19,6 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A dynamic menu library and client program inspired by dmenu";
-    homepage = src.meta.homepage;
     license = with licenses; [ gpl3 lgpl3 ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/applications/window-managers/velox/swc.nix b/pkgs/applications/window-managers/velox/swc.nix
index a2f98b8b65e7..3bf21969a134 100644
--- a/pkgs/applications/window-managers/velox/swc.nix
+++ b/pkgs/applications/window-managers/velox/swc.nix
@@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A library for making a simple Wayland compositor";
-    homepage    = src.meta.homepage;
     license     = lib.licenses.mit;
     platforms   = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ];
diff --git a/pkgs/applications/window-managers/velox/wld.nix b/pkgs/applications/window-managers/velox/wld.nix
index d85f8212ec47..0d6cad2a4958 100644
--- a/pkgs/applications/window-managers/velox/wld.nix
+++ b/pkgs/applications/window-managers/velox/wld.nix
@@ -24,7 +24,6 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "A primitive drawing library targeted at Wayland";
-    homepage    = src.meta.homepage;
     license     = lib.licenses.mit;
     platforms   = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ];
diff --git a/pkgs/build-support/emacs/generic.nix b/pkgs/build-support/emacs/generic.nix
index 6fa27f098392..7172e502e641 100644
--- a/pkgs/build-support/emacs/generic.nix
+++ b/pkgs/build-support/emacs/generic.nix
@@ -20,8 +20,6 @@ let
   defaultMeta = {
     broken = false;
     platforms = emacs.meta.platforms;
-  } // optionalAttrs ((args.src.meta.homepage or "") != "") {
-    homepage = args.src.meta.homepage;
   };
 
 in
diff --git a/pkgs/development/interpreters/pixie/dust.nix b/pkgs/development/interpreters/pixie/dust.nix
index 4a7f3423defd..43128dcbda5a 100644
--- a/pkgs/development/interpreters/pixie/dust.nix
+++ b/pkgs/development/interpreters/pixie/dust.nix
@@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Provides tooling around pixie, e.g. a nicer repl, running tests and fetching dependencies";
-    homepage = src.meta.homepage;
     license = stdenv.lib.licenses.lgpl3;
     platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;
   };
diff --git a/pkgs/development/libraries/hotpatch/default.nix b/pkgs/development/libraries/hotpatch/default.nix
index df3581cc8095..cd26d44f90fa 100644
--- a/pkgs/development/libraries/hotpatch/default.nix
+++ b/pkgs/development/libraries/hotpatch/default.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Hot patching executables on Linux using .so file injection";
-    homepage = src.meta.homepage;
     license = licenses.bsd3;
     maintainers = [ maintainers.gnidorah ];
     platforms = ["i686-linux" "x86_64-linux"];
diff --git a/pkgs/development/python-modules/bitcoinlib/default.nix b/pkgs/development/python-modules/bitcoinlib/default.nix
index b012fd24aa01..8c6a228e6d28 100644
--- a/pkgs/development/python-modules/bitcoinlib/default.nix
+++ b/pkgs/development/python-modules/bitcoinlib/default.nix
@@ -20,7 +20,6 @@ in buildPythonPackage rec {
   '';
 
   meta = {
-    homepage = src.meta.homepage;
     description = "Easy interface to the Bitcoin data structures and protocol";
     license = with lib.licenses; [ gpl3 ];
     maintainers = with lib.maintainers; [ jb55 ];
diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 675c2ab4b4d8..fefb2782c33b 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   sourceRoot = "source/Quake";
-  
+
   buildInputs = [
     makeWrapper gzip SDL2 libvorbis libmad vulkan-loader.dev
   ];
@@ -28,10 +28,9 @@ stdenv.mkDerivation rec {
   '';
 
   enableParallelBuilding = true;
-  
+
   meta = {
     description = "Vulkan Quake port based on QuakeSpasm";
-    homepage = src.meta.homepage;
     longDescription = ''
       vkQuake is a Quake 1 port using Vulkan instead of OpenGL for rendering.
       It is based on the popular QuakeSpasm port and runs all mods compatible with it
@@ -40,7 +39,7 @@ stdenv.mkDerivation rec {
       passes & sub passes, pipeline barriers & synchronization, compute shaders, push &
       specialization constants, CPU/GPU parallelism and memory pooling.
     '';
-  
+
     platforms = stdenv.lib.platforms.linux;
     maintainers = [ stdenv.lib.maintainers.gnidorah ];
   };
diff --git a/pkgs/misc/themes/kde2/default.nix b/pkgs/misc/themes/kde2/default.nix
index 1d281b3ac90d..eb63734f63b3 100644
--- a/pkgs/misc/themes/kde2/default.nix
+++ b/pkgs/misc/themes/kde2/default.nix
@@ -22,7 +22,6 @@ in stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "KDE 2 window decoration ported to Plasma 5";
-    homepage = src.meta.homepage;
     license = licenses.bsd2;
     platforms = platforms.linux;
   };
diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
index 78a38e07cc29..75bc86d2a6d8 100644
--- a/pkgs/tools/admin/certbot/default.nix
+++ b/pkgs/tools/admin/certbot/default.nix
@@ -43,7 +43,6 @@ python2Packages.buildPythonApplication rec {
   '';
 
   meta = with stdenv.lib; {
-    homepage = src.meta.homepage;
     description = "ACME client that can obtain certs and extensibly update server configurations";
     platforms = platforms.unix;
     maintainers = [ maintainers.domenkozar ];
diff --git a/pkgs/tools/misc/zabbix-cli/default.nix b/pkgs/tools/misc/zabbix-cli/default.nix
index f56f680c9ebb..92b195c456f2 100644
--- a/pkgs/tools/misc/zabbix-cli/default.nix
+++ b/pkgs/tools/misc/zabbix-cli/default.nix
@@ -22,7 +22,6 @@ in pythonPackages.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Command-line interface for Zabbix";
-    homepage = src.meta.homepage;
     license = [ licenses.gpl3 ];
     maintainers = [ maintainers.womfoo ];
   };
diff --git a/pkgs/tools/security/eschalot/default.nix b/pkgs/tools/security/eschalot/default.nix
index d628a28023a4..83a7e3db2ec0 100644
--- a/pkgs/tools/security/eschalot/default.nix
+++ b/pkgs/tools/security/eschalot/default.nix
@@ -20,7 +20,6 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Tor hidden service name generator";
-    homepage = src.meta.homepage;
     license = licenses.isc;
     platforms = platforms.unix;
     maintainers = with maintainers; [ dotlambda ];
