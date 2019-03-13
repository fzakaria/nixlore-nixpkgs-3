From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] mpd: 0.21.5 -> 0.21.6
Date: Wed, 13 Mar 2019 22:35:15 +0000
Message-ID: <57608.patch.3285000f2a4f@nixpkgs.nixlore.dev>
In-Reply-To: <57608@nixpkgs.nixlore.dev>
References: <57608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57608/commits/3285000f2a4f7c9fd6c3f8081b6a265d90ecd981
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mpd/default.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
index 717f6baf2e2e..466ff5a1418c 100644
--- a/pkgs/servers/mpd/default.nix
+++ b/pkgs/servers/mpd/default.nix
@@ -11,19 +11,18 @@
 # Outputs
 , alsaLib, libjack2, libpulseaudio, libshout
 # Misc
-, icu, sqlite, avahi, dbus
+, icu, sqlite, avahi, dbus, pcre, libgcrypt, expat
 # Services
 , yajl
 # Client support
 , mpd_clientlib
 # Tag support
 , libid3tag
-#, features ? []
 }:
 
 let
   major = "0.21";
-  minor = "5";
+  minor = "6";
 
   lib = stdenv.lib;
   mkDisable = f: "-D${f}=disabled";
@@ -31,6 +30,9 @@ let
   keys = lib.mapAttrsToList (k: v: k);
 
   featureDependencies = {
+    # Storage plugins
+    udisks        = [ dbus ];
+    webdav        = [ curl expat ];
     # Input plugins
     curl          = [ curl ];
     mms           = [ libmms ];
@@ -61,19 +63,23 @@ let
     jack          = [ libjack2 ];
     pulse         = [ libpulseaudio ];
     shout         = [ libshout ];
-    # Misc
-    icu           = [ icu ];
-    sqlite        = [ sqlite ];
-    zeroconf      = [ avahi dbus ];
     # Commercial services
+    qobuz         = [ curl libgcrypt yajl ];
     soundcloud    = [ curl yajl ];
+    tidal         = [ curl yajl ];
     # Client support
     libmpdclient  = [ mpd_clientlib ];
     # Tag support
     id3tag        = [ libid3tag ];
     # Misc
+    dbus          = [ dbus ];
+    expat         = [ expat ];
+    icu           = [ icu ];
+    pcre          = [ pcre ];
+    sqlite        = [ sqlite ];
     systemd       = [ systemd ];
     yajl          = [ yajl ];
+    zeroconf      = [ avahi dbus ];
   };
 
   features = keys featureDependencies;
@@ -93,7 +99,7 @@ in stdenv.mkDerivation rec {
     owner  = "MusicPlayerDaemon";
     repo   = "MPD";
     rev    = "v${version}";
-    sha256 = "0bdnng34hwmwy5hll6ks3yksw3l77w9vaip2l6wkilqhzyibkbpl";
+    sha256 = "14523la9jz16sf267m4a5n3hl3nx5a3ki42j17z7fz668bjw1v9s";
   };
 
   buildInputs = [ glib boost ]
