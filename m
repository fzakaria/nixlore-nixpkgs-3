From: "codyopel" <codyopel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpdris2: fix version & locale directory
Date: Mon, 01 Jun 2015 05:09:26 +0000
Message-ID: <8106.patch.217093877de3@nixpkgs.nixlore.dev>
In-Reply-To: <8106@nixpkgs.nixlore.dev>
References: <8106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8106/commits/217093877de3a801be8a31dc98c92f49462aa8b6
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/mpdris2/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/audio/mpdris2/default.nix b/pkgs/tools/audio/mpdris2/default.nix
index 82ddc85fd880..5cca8d6171c8 100644
--- a/pkgs/tools/audio/mpdris2/default.nix
+++ b/pkgs/tools/audio/mpdris2/default.nix
@@ -3,17 +3,21 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "mpDris2";
+  name = "mpDris2-${version}";
   version = "0.6";
 
   src = fetchurl {
-    url = "https://github.com/eonpatapon/${name}/archive/${version}.tar.gz";
+    url = "https://github.com/eonpatapon/mpDris2/archive/${version}.tar.gz";
     sha256 = "0zdmamj2ldhr6y3s464w8y2x3yizda784jnlrg3j3myfabssisvz";
   };
 
-  buildInputs = [ intltool autoreconfHook ];
+  makeFlags = [
+    "DATADIRNAME=share"
+  ];
+
+  nativeBuildInputs = [ autoreconfHook intltool ];
   propagatedBuildInputs = [ python wrapPython ];
-  pythonPath = [ mpd pygtk dbus pynotify ];
+  pythonPath = [ dbus mpd pygtk pynotify ];
   postInstall = "wrapPythonPrograms";
 
   meta = with stdenv.lib; {
