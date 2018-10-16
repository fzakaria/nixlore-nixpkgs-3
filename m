From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plex 1.15 fixup
Date: Tue, 16 Oct 2018 04:02:04 +0000
Message-ID: <48506.patch.45059eb55491@nixpkgs.nixlore.dev>
In-Reply-To: <48506@nixpkgs.nixlore.dev>
References: <48506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48506/commits/45059eb5549192d4731efa73bc2370e9972cd563
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/plex.nix | 4 ++--
 pkgs/servers/plex/default.nix        | 9 +++++----
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/plex.nix b/nixos/modules/services/misc/plex.nix
index ee7a7e2219a0..f88f35afbdd5 100644
--- a/nixos/modules/services/misc/plex.nix
+++ b/nixos/modules/services/misc/plex.nix
@@ -52,10 +52,10 @@ in
       };
       environment = {
         PLEX_MEDIA_SERVER_APPLICATION_SUPPORT_DIR=cfg.dataDir;
-        PLEX_MEDIA_SERVER_HOME="${cfg.package}/usr/lib/plexmediaserver";
+        #PLEX_MEDIA_SERVER_HOME="${cfg.package}/usr/lib/plexmediaserver";
         PLEX_MEDIA_SERVER_MAX_PLUGIN_PROCS="6";
         PLEX_MEDIA_SERVER_TMPDIR="/tmp";
-        LD_LIBRARY_PATH="/run/opengl-driver/lib:${cfg.package}/usr/lib/plexmediaserver";
+        LD_LIBRARY_PATH="/run/opengl-driver/lib:${cfg.package}/usr/lib/plexmediaserver/lib";
         LC_ALL="en_US.UTF-8";
         LANG="en_US.UTF-8";
       };
diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 7a6cde62dba9..4a2ecbbc616d 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -2,11 +2,11 @@
 
 let
   name = "plexmediaserver-${version}";
-  version = "1.14.1.5488-cc260c476";
+  version = "1.15.0.659-9311f93fd";
 
   src = fetchurl {
-    url = "https://downloads.plex.tv/plex-media-server/${version}/${name}.x86_64.rpm";
-    sha256 = "0h2w5xqw8r9iinbibdwj8bi7vb72yzhvna5hrb8frp6fbkrhds4f";
+    url = "https://downloads.plex.tv/plex-media-server-new/${version}/redhat/${name}.x86_64.rpm";
+    sha256 = "0mi4s4x6w7zib4dnglri8h2lllr1lcnzab302wzbrwsg5vy8fnwr";
   };
 
   shellScript = content: writeScript "script" "#!${stdenv.shell}\n${content}";
@@ -23,6 +23,7 @@ buildFHSUserEnv {
   name = "plexmediaserver";
 
   runScript = shellScript ''
+    set -x
     db=$HOME/com.plexapp.plugins.library.db
     root=${app}/lib/plexmediaserver
 
@@ -31,7 +32,7 @@ buildFHSUserEnv {
     fi
     ln -s "$db" /db
 
-    LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$root exec "$root/Plex Media Server"
+    LD_LIBRARY_PATH=$LD_LIBRARY_PATH:$root/lib exec "$root/Plex Media Server"
   '';
 
   meta = with stdenv.lib; {
