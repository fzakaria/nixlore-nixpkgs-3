From: "Florian Pester" <florian.pester@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] forked-daapd: init at 27.2
Date: Sun, 19 Apr 2020 11:46:52 +0000
Message-ID: <85550.patch.ba5657f53ae3@nixpkgs.nixlore.dev>
In-Reply-To: <85550@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550/commits/ba5657f53ae3d9fdab999a4cc6d4d967b0283af1
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/forked-daapd/default.nix | 87 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/servers/forked-daapd/default.nix

diff --git a/pkgs/servers/forked-daapd/default.nix b/pkgs/servers/forked-daapd/default.nix
new file mode 100644
index 000000000000..decbc6f97ccb
--- /dev/null
+++ b/pkgs/servers/forked-daapd/default.nix
@@ -0,0 +1,87 @@
+{ stdenv,
+  fetchFromGitHub,
+  avahi,
+  antlr3,
+  autoconf,
+  autoreconfHook,
+  curl,
+  ffmpeg,
+  gawk,
+  gettext,
+  gnutls,
+  gperf,
+  json_c,
+  minixml,
+  openssl,
+  libantlr3c,
+  libconfuse,
+  libevent,
+  libgcrypt,
+  libgpgerror,
+  libplist,
+  libsodium,
+  libunistring,
+  libuv,
+  libwebsockets,
+  pkg-config,
+  protobufc,
+  pulseaudio,
+  sqlite,
+  zlib,
+  spotifySupport ? false, libspotify ? null
+}:
+
+stdenv.mkDerivation rec {
+  pname = "forked-daapd";
+  version = "27.2";
+
+  src = fetchFromGitHub {
+    repo = pname;
+    owner = "ejurgensen";
+    rev = version;
+    sha256 = "027ysyc906g1czrpks0qla29ysma9vij88n75v09flajw2d09k6b";
+  };
+
+  nativeBuildInputs = [ antlr3
+                        autoconf
+                        autoreconfHook
+                        ffmpeg
+                        gawk
+                        gettext
+                        gnutls
+                        gperf
+                        json_c
+                        libantlr3c
+                        libconfuse
+                        libevent
+                        libgcrypt
+                        libgpgerror
+                        libplist
+                        libsodium
+                        libunistring
+                        libuv
+                        libwebsockets
+                        minixml
+                        openssl
+                        pkg-config
+                        protobufc
+                        pulseaudio
+                        sqlite
+                        zlib ];
+
+  buildInputs = [ avahi curl ] ++ stdenv.lib.optional spotifySupport libspotify;
+
+  configureFlags = [ "--enable-chromecast"
+                     "--enable-lastfm"
+                     "--with-pulseaudio"
+                   ] ++ stdenv.lib.optional spotifySupport "--enable-spotify";
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    homepage = "https://ejurgensen.github.io/forked-daapd";
+    description = "Linux/FreeBSD DAAP (iTunes) and MPD media server with support for AirPlay devices (multiroom), Apple Remote (and compatibles), Chromecast, Spotify and internet radio.";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ flyfloh ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45bff7bd1890..44bfccf0df56 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -441,6 +441,8 @@ in
 
   fetchgx = callPackage ../build-support/fetchgx { };
 
+  forked-daapd = callPackage ../servers/forked-daapd { };
+
   resolveMirrorURLs = {url}: fetchurl {
     showURLs = true;
     inherit url;
