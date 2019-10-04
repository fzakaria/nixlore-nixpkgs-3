From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Fix indentation
Date: Fri, 04 Oct 2019 12:25:31 +0000
Message-ID: <70392.patch.435010585a1e@nixpkgs.nixlore.dev>
In-Reply-To: <70392@nixpkgs.nixlore.dev>
References: <70392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70392/commits/435010585a1e095a02cb34a7b32794c040f459e0
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/default.nix | 94 +++++++++++++++---------------
 1 file changed, 47 insertions(+), 47 deletions(-)

diff --git a/pkgs/tools/audio/beets/default.nix b/pkgs/tools/audio/beets/default.nix
index a1082b795729..f0f388f6e13d 100644
--- a/pkgs/tools/audio/beets/default.nix
+++ b/pkgs/tools/audio/beets/default.nix
@@ -6,49 +6,49 @@
 # Attributes needed for tests of the external plugins
 , callPackage, beets
 
-, enableAcousticbrainz ? true
+, enableAcousticbrainz        ? true
 # The closure size will grow rather big if this'll be enabled
 , enableAcousticbrainzSubmit  ? false, essentia ? null
-, enableAcoustid       ? true
-, enableBadfiles       ? true, flac ? null, mp3val ? null
-, enableConvert        ? true, ffmpeg ? null
-, enableDiscogs        ? true
-, enableEmbyupdate     ? true
-, enableFetchart       ? true
-, enableGmusic         ? true
-, enableKeyfinder      ? true, keyfinder-cli ? null
-, enableKodiupdate     ? true
-, enableLastfm         ? true
-, enableLoadext        ? true
-, enableMpd            ? true
-, enablePlaylist       ? true
-, enableReplaygain     ? true, bs1770gain ? null
-, enableSonosUpdate    ? true
-, enableSubsonicupdate ? true
-, enableThumbnails     ? true
-, enableWeb            ? true
+, enableAcoustid              ? true
+, enableBadfiles              ? true, flac ? null, mp3val ? null
+, enableConvert               ? true, ffmpeg ? null
+, enableDiscogs               ? true
+, enableEmbyupdate            ? true
+, enableFetchart              ? true
+, enableGmusic                ? true
+, enableKeyfinder             ? true, keyfinder-cli ? null
+, enableKodiupdate            ? true
+, enableLastfm                ? true
+, enableLoadext               ? true
+, enableMpd                   ? true
+, enablePlaylist              ? true
+, enableReplaygain            ? true, bs1770gain ? null
+, enableSonosUpdate           ? true
+, enableSubsonicupdate        ? true
+, enableThumbnails            ? true
+, enableWeb                   ? true
 
 # External plugins
-, enableAlternatives   ? false
-, enableCopyArtifacts  ? false
+, enableAlternatives          ? false
+, enableCopyArtifacts         ? false
 
 , bashInteractive, bash-completion
 }:
 
-assert enableAcoustid    -> pythonPackages.pyacoustid     != null;
+assert enableAcoustid             -> pythonPackages.pyacoustid     != null;
 assert enableAcousticbrainzSubmit -> essentia != null;
-assert enableBadfiles    -> flac != null && mp3val != null;
-assert enableConvert     -> ffmpeg != null;
-assert enableDiscogs     -> pythonPackages.discogs_client != null;
-assert enableFetchart    -> pythonPackages.responses      != null;
-assert enableGmusic      -> pythonPackages.gmusicapi      != null;
-assert enableKeyfinder   -> keyfinder-cli != null;
-assert enableLastfm      -> pythonPackages.pylast         != null;
-assert enableMpd         -> pythonPackages.mpd2           != null;
-assert enableReplaygain  -> bs1770gain                    != null;
-assert enableSonosUpdate -> pythonPackages.soco           != null;
-assert enableThumbnails  -> pythonPackages.pyxdg          != null;
-assert enableWeb         -> pythonPackages.flask          != null;
+assert enableBadfiles             -> flac != null && mp3val != null;
+assert enableConvert              -> ffmpeg != null;
+assert enableDiscogs              -> pythonPackages.discogs_client != null;
+assert enableFetchart             -> pythonPackages.responses      != null;
+assert enableGmusic               -> pythonPackages.gmusicapi      != null;
+assert enableKeyfinder            -> keyfinder-cli != null;
+assert enableLastfm               -> pythonPackages.pylast         != null;
+assert enableMpd                  -> pythonPackages.mpd2           != null;
+assert enableReplaygain           -> bs1770gain                    != null;
+assert enableSonosUpdate          -> pythonPackages.soco           != null;
+assert enableThumbnails           -> pythonPackages.pyxdg          != null;
+assert enableWeb                  -> pythonPackages.flask          != null;
 
 with stdenv.lib;
 
@@ -133,7 +133,7 @@ in pythonPackages.buildPythonApplication rec {
     pythonPackages.gst-python
     pythonPackages.pygobject3
     gobject-introspection
-  ] ++ optional enableAcoustid      pythonPackages.pyacoustid
+  ] ++ optional enableAcoustid              pythonPackages.pyacoustid
     ++ optional enableAcousticbrainzSubmit  essentia
     ++ optional (enableFetchart
               || enableEmbyupdate
@@ -142,18 +142,18 @@ in pythonPackages.buildPythonApplication rec {
               || enablePlaylist
               || enableSubsonicupdate
               || enableAcousticbrainz)
-                                    pythonPackages.requests
-    ++ optional enableConvert       ffmpeg
-    ++ optional enableDiscogs       pythonPackages.discogs_client
-    ++ optional enableGmusic        pythonPackages.gmusicapi
-    ++ optional enableKeyfinder     keyfinder-cli
-    ++ optional enableLastfm        pythonPackages.pylast
-    ++ optional enableMpd           pythonPackages.mpd2
-    ++ optional enableSonosUpdate   pythonPackages.soco
-    ++ optional enableThumbnails    pythonPackages.pyxdg
-    ++ optional enableWeb           pythonPackages.flask
-    ++ optional enableAlternatives  plugins.alternatives
-    ++ optional enableCopyArtifacts plugins.copyartifacts;
+                                            pythonPackages.requests
+    ++ optional enableConvert               ffmpeg
+    ++ optional enableDiscogs               pythonPackages.discogs_client
+    ++ optional enableGmusic                pythonPackages.gmusicapi
+    ++ optional enableKeyfinder             keyfinder-cli
+    ++ optional enableLastfm                pythonPackages.pylast
+    ++ optional enableMpd                   pythonPackages.mpd2
+    ++ optional enableSonosUpdate           pythonPackages.soco
+    ++ optional enableThumbnails            pythonPackages.pyxdg
+    ++ optional enableWeb                   pythonPackages.flask
+    ++ optional enableAlternatives          plugins.alternatives
+    ++ optional enableCopyArtifacts         plugins.copyartifacts;
 
   buildInputs = [
     imagemagick
