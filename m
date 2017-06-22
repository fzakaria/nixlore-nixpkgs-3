From: "Alexey Lebedeff" <alebedev@mirantis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dosbox: 0.74 -> svn
Date: Thu, 22 Jun 2017 13:50:18 +0000
Message-ID: <26763.patch.a78a719e9e20@nixpkgs.nixlore.dev>
In-Reply-To: <26763@nixpkgs.nixlore.dev>
References: <26763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26763/commits/a78a719e9e20de3b6b957dd3ce62276cffe26c64
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 0.74 (released in 2012) of dosbox segfauls, as described at:
https://www.reddit.com/r/linux_gaming/comments/4dxfei/dosbox_segmentation_fault_core_dumped/

dosbox versioning scheme uses only 2 components, so I assume that
using "0.74-4024" is a future-proof method (see the list of existing
https://sourceforge.net/projects/dosbox/files/dosbox/).

Missing dependencies were added:
- SDL_sound - for mounting .cue files with compressed sound
- SDL_net - for IPX support
- libpng - for making screenshots
---
 pkgs/misc/emulators/dosbox/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/misc/emulators/dosbox/default.nix b/pkgs/misc/emulators/dosbox/default.nix
index f7400e4b7615..faf23a61b083 100644
--- a/pkgs/misc/emulators/dosbox/default.nix
+++ b/pkgs/misc/emulators/dosbox/default.nix
@@ -1,11 +1,13 @@
-{ stdenv, fetchurl, SDL, makeDesktopItem, mesa }:
+{ stdenv, fetchurl, fetchsvn, SDL, SDL_net, SDL_sound, libpng, makeDesktopItem, mesa, autoreconfHook }:
 
-stdenv.mkDerivation rec { 
-  name = "dosbox-0.74";
+let revision = "4024";
+in stdenv.mkDerivation rec {
+  name = "dosbox-0.74-${revision}";
 
-  src = fetchurl {
-    url = "mirror://sourceforge/dosbox/${name}.tar.gz";
-    sha256 = "01cfjc5bs08m4w79nbxyv7rnvzq2yckmgrbq36njn06lw8b4kxqk";
+  src = fetchsvn {
+    url = "https://dosbox.svn.sourceforge.net/svnroot/dosbox/dosbox/trunk";
+    rev = revision;
+    sha256 = "16s6xwmz7992l0kg6cj9aqk21cc0p6c0dn0x0sx5iadbbll7ma6p";
   };
 
   patches =
@@ -20,7 +22,7 @@ stdenv.mkDerivation rec {
 
   hardeningDisable = [ "format" ];
 
-  buildInputs = [ SDL mesa ];
+  buildInputs = [ SDL SDL_net SDL_sound libpng mesa autoreconfHook ];
 
   desktopItem = makeDesktopItem {
     name = "dosbox";
