From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add support for absubmit plugin using essentia
Date: Fri, 04 Oct 2019 12:25:30 +0000
Message-ID: <70392.patch.5ec290fa4b21@nixpkgs.nixlore.dev>
In-Reply-To: <70392@nixpkgs.nixlore.dev>
References: <70392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70392/commits/5ec290fa4b2164880427b1e432c830688d6bc88d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using essentia (#70389), it's possible to enable the absubmit plugin.
---
 pkgs/tools/audio/beets/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index 21cf24f9e170..a1082b795729 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -7,6 +7,8 @@
 , callPackage, beets
 
 , enableAcousticbrainz ? true
+# The closure size will grow rather big if this'll be enabled
+, enableAcousticbrainzSubmit  ? false, essentia ? null
 , enableAcoustid       ? true
 , enableBadfiles       ? true, flac ? null, mp3val ? null
 , enableConvert        ? true, ffmpeg ? null
@@ -34,6 +36,7 @@
 }:
 
 assert enableAcoustid    -> pythonPackages.pyacoustid     != null;
+assert enableAcousticbrainzSubmit -> essentia != null;
 assert enableBadfiles    -> flac != null && mp3val != null;
 assert enableConvert     -> ffmpeg != null;
 assert enableDiscogs     -> pythonPackages.discogs_client != null;
@@ -52,6 +55,7 @@ with stdenv.lib;
 let
   optionalPlugins = {
     acousticbrainz = enableAcousticbrainz;
+    absubmit = enableAcousticbrainzSubmit;
     badfiles = enableBadfiles;
     chroma = enableAcoustid;
     convert = enableConvert;
@@ -130,6 +134,7 @@ in pythonPackages.buildPythonApplication rec {
     pythonPackages.pygobject3
     gobject-introspection
   ] ++ optional enableAcoustid      pythonPackages.pyacoustid
+    ++ optional enableAcousticbrainzSubmit  essentia
     ++ optional (enableFetchart
               || enableEmbyupdate
               || enableKodiupdate
@@ -196,6 +201,9 @@ in pythonPackages.buildPythonApplication rec {
     ' beetsplug/replaygain.py
     sed -i -e 's/if has_program.*bs1770gain.*:/if True:/' \
       test/test_replaygain.py
+  '' + optionalString enableAcousticbrainzSubmit ''
+    # Replace the extractor's executable name searched in $PATH with the absolute path of the executable from the store
+    sed -i -e s,streaming_extractor_music,${essentia}/bin/essentia_streaming_extractor_music,g beetsplug/absubmit.py
   '';
 
   postInstall = ''
