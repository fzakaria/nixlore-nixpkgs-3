From: "Tad Fisher" <tadfisher@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex: modernize package, support i686
Date: Tue, 23 Apr 2019 05:55:22 +0000
Message-ID: <60070.patch.a80a96054443@nixpkgs.nixlore.dev>
In-Reply-To: <60070@nixpkgs.nixlore.dev>
References: <60070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60070/commits/a80a96054443e21fb42bcbc331e8fdd95d3a45ce
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/plex/default.nix | 52 ++++++++++++-----------------------
 pkgs/servers/plex/update.sh   | 26 ++++++++++++++++++
 2 files changed, 43 insertions(+), 35 deletions(-)
 create mode 100755 pkgs/servers/plex/update.sh

diff --git a/pkgs/servers/plex/default.nix b/pkgs/servers/plex/default.nix
index 5c69ecd39f82..1fbf566de268 100644
--- a/pkgs/servers/plex/default.nix
+++ b/pkgs/servers/plex/default.nix
@@ -1,28 +1,20 @@
-{ config, stdenv, fetchurl, rpmextract, glibc
+{ stdenv, fetchurl, autoPatchelfHook, rpmextract
 , dataDir ? "/var/lib/plex" # Plex's data directory must be baked into the package due to symlinks.
-, enablePlexPass ? config.plex.enablePlexPass or false
 }:
 
-let
-  plexPass = throw "Plex pass has been removed at upstream's request; please unset nixpkgs.config.plex.pass";
-  plexpkg = if enablePlexPass then plexPass else {
-    version = "1.15.3.876";
-    vsnHash = "ad6e39743";
-    sha256 = "01g7wccm01kg3nhf3qrmwcn20nkpv0bqz6zqv2gq5v03ps58h6g5";
-  };
-
-in stdenv.mkDerivation rec {
+stdenv.mkDerivation rec {
   name = "plex-${version}";
-  version = plexpkg.version;
-  vsnHash = plexpkg.vsnHash;
-  sha256 = plexpkg.sha256;
+  version = "1.15.3.876";
 
-  src = fetchurl {
-    url = "https://downloads.plex.tv/plex-media-server-new/${version}-${vsnHash}/redhat/plexmediaserver-${version}-${vsnHash}.x86_64.rpm";
-    inherit sha256;
-  };
+  src = fetchurl (if stdenv.hostPlatform.system == "x86_64-linux" then {
+    url = "https://downloads.plex.tv/plex-media-server-new/1.15.3.876-ad6e39743/redhat/plexmediaserver-1.15.3.876-ad6e39743.x86_64.rpm";
+    sha256 = "01g7wccm01kg3nhf3qrmwcn20nkpv0bqz6zqv2gq5v03ps58h6g5";
+  } else if stdenv.hostPlatform.system == "i686-linux" then {
+    url = "https://downloads.plex.tv/plex-media-server-new/1.15.3.876-ad6e39743/redhat/plexmediaserver-1.15.3.876-ad6e39743.i686.rpm";
+    sha256 = "0ay7brgsh6lwy59b0z84c31kq4n7brsy7m51wk860a1dypqg01k5";
+  } else throw "plex: unsupported platform: ${stdenv.hostPlatform.system}");
 
-  buildInputs = [ rpmextract glibc ];
+  nativeBuildInputs = [ autoPatchelfHook rpmextract ];
 
   phases = [ "unpackPhase" "installPhase" "fixupPhase" "distPhase" ];
 
@@ -34,23 +26,11 @@ in stdenv.mkDerivation rec {
     install -d $out/usr/lib
     cp -dr --no-preserve='ownership' usr/lib/plexmediaserver $out/usr/lib/
 
-    # Now we need to patch up the executables and libraries to work on Nix.
-    # Side note: PLEASE don't put spaces in your binary names. This is stupid.
-    for bin in "Plex Media Server"              \
-               "Plex Commercial Skipper"        \
-               "Plex DLNA Server"               \
-               "Plex Media Scanner"             \
-               "Plex Relay"                     \
-               "Plex Script Host"               \
-               "Plex Transcoder"                \
-               "Plex Tuner Service"             ; do
-      patchelf --set-interpreter "${glibc.out}/lib/ld-linux-x86-64.so.2" "$out/usr/lib/plexmediaserver/$bin"
-      patchelf --set-rpath "$out/usr/lib/plexmediaserver/lib" "$out/usr/lib/plexmediaserver/$bin"
+    # Mark binaries as executable for autoPatchelfHook
+    for f in $out/usr/lib/plexmediaserver/lib/*.so*; do
+      chmod +x $f
     done
 
-    find $out/usr/lib/plexmediaserver/Resources -type f -a -perm -0100 \
-        -print -exec patchelf --set-interpreter "${glibc.out}/lib/ld-linux-x86-64.so.2" '{}' \;
-
     # Our next problem is the "Resources" directory in /usr/lib/plexmediaserver.
     # This is ostensibly a skeleton directory, which contains files that Plex
     # copies into its folder in /var. Unfortunately, there are some SQLite
@@ -67,10 +47,12 @@ in stdenv.mkDerivation rec {
     done
   '';
 
+  passthru.updateScript = ./update.sh;
+
   meta = with stdenv.lib; {
     homepage = http://plex.tv/;
     license = licenses.unfree;
-    platforms = platforms.linux;
+    platforms = [ "i686-linux" "x86_64-linux" ];
     maintainers = with stdenv.lib.maintainers; [ colemickens forkk thoughtpolice pjones lnl7 ];
     description = "Media / DLNA server";
     longDescription = ''
diff --git a/pkgs/servers/plex/update.sh b/pkgs/servers/plex/update.sh
new file mode 100755
index 000000000000..7b3205244ec5
--- /dev/null
+++ b/pkgs/servers/plex/update.sh
@@ -0,0 +1,26 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts coreutils curl findutils jq
+
+set -eu -o pipefail
+
+manifest=$(curl -s https://plex.tv/api/downloads/5.json)
+version=$(echo "$manifest" | jq -r '.computer.Linux.version | split("-") | .[0]')
+
+# Mapping of nixpkgs platform to plex platform.
+systems='{"i686-linux": "linux-x86", "x86_64-linux": "linux-x86_64"}'
+
+for system in "i686-linux" "x86_64-linux"; do
+  # The script will not perform an update when the version attribute is updated for the previous
+  # system, so we need to clear it before each run.
+  update-source-version plex 0 0000000000000000000000000000000000000000000000000000000000000000 \
+   --system=$system
+
+  echo "$manifest" \
+      | jq -r --arg system "$system" --argjson systems "$systems" '
+        ($systems | .[$system]) as $build
+        | .computer.Linux.releases
+        | map(select(.distro == "redhat" and .build == $build))
+        | .[]
+        | .url' \
+      | xargs -i update-source-version plex "$version" '' {} --system=$system
+done
