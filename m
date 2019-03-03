From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fragments: init at 1.3
Date: Sun, 03 Mar 2019 22:52:29 +0000
Message-ID: <56793.patch.0dcfad692f20@nixpkgs.nixlore.dev>
In-Reply-To: <56793@nixpkgs.nixlore.dev>
References: <56793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56793/commits/0dcfad692f20ca5042d040c5d29813907c1c359a
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/p2p/fragments/default.nix      | 56 +++++++++++++++++++
 .../p2p/fragments/find_library.patch          | 24 ++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 82 insertions(+)
 create mode 100644 pkgs/applications/networking/p2p/fragments/default.nix
 create mode 100644 pkgs/applications/networking/p2p/fragments/find_library.patch

diff --git a/pkgs/applications/networking/p2p/fragments/default.nix b/pkgs/applications/networking/p2p/fragments/default.nix
new file mode 100644
index 000000000000..31d2e34cedca
--- /dev/null
+++ b/pkgs/applications/networking/p2p/fragments/default.nix
@@ -0,0 +1,56 @@
+{ stdenv, fetchgit, meson, ninja, cmake, desktop-file-utils, automake, autoconf, libtool, libevent, openssl, zlib, pkgconfig, libgee, curl, vala, glib, python3, gtk3, libhandy, hicolor-icon-theme, wrapGAppsHook }:
+
+stdenv.mkDerivation rec {
+  pname = "fragments";
+  version = "1.3";
+
+  src = fetchgit {
+    url = "https://gitlab.gnome.org/World/Fragments";
+    rev = version;
+    fetchSubmodules = true;
+    sha256 = "0wz70yvl5ndv93bn0993scq1ys18q15n03nnjmlplj5j8l8yammz";
+  };
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    cmake
+    desktop-file-utils
+    libtool
+    meson
+    ninja
+    pkgconfig
+    python3
+    vala
+    wrapGAppsHook
+  ];
+
+  buildInputs = [
+    curl
+    glib
+    gtk3
+    hicolor-icon-theme
+    libevent
+    libgee
+    libhandy
+    openssl
+    zlib
+  ];
+
+  patches = [ ./find_library.patch ];
+
+  postPatch = ''
+    chmod +x build-aux/*
+    patchShebangs build-aux
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  meta = with stdenv.lib; {
+    description = "An easy to use BitTorrent client which follows the GNOME HIG and includes well thought-out features";
+    homepage = https://gitlab.gnome.org/World/Fragments;
+    maintainers = with maintainers; [ worldofpeace ];
+    platforms = platforms.linux;
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/applications/networking/p2p/fragments/find_library.patch b/pkgs/applications/networking/p2p/fragments/find_library.patch
new file mode 100644
index 000000000000..43b1f38c9a3e
--- /dev/null
+++ b/pkgs/applications/networking/p2p/fragments/find_library.patch
@@ -0,0 +1,24 @@
+diff --git a/submodules/meson.build b/submodules/meson.build
+index 53e73a2..c2132b8 100644
+--- a/submodules/meson.build
++++ b/submodules/meson.build
+@@ -5,12 +5,12 @@ dht_lib = meson.get_compiler('c').find_library('dht', dirs: join_paths (meson.so
+ natpmp_lib = meson.get_compiler('c').find_library('natpmp', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'third-party', 'natpmp', 'lib'))
+ event_lib = meson.get_compiler('c').find_library('event')
+ 
+-curl_lib = meson.get_compiler('c').find_library('libcurl')
+-crypto_lib = meson.get_compiler('c').find_library('libcrypto')
+-pthread_lib = meson.get_compiler('c').find_library('libpthread', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'libtransmission'))
+-zlib_lib = meson.get_compiler('c').find_library('libz', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'libtransmission'))
++curl_lib = meson.get_compiler('c').find_library('curl')
++crypto_lib = meson.get_compiler('c').find_library('crypto')
++pthread_lib = meson.get_compiler('c').find_library('pthread', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'libtransmission'))
++zlib_lib = meson.get_compiler('c').find_library('z')
+ 
+ transmission_include = include_directories('transmission/')
+-transmission_lib = meson.get_compiler('c').find_library('libtransmission', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'libtransmission'))
++transmission_lib = meson.get_compiler('c').find_library('transmission', dirs: join_paths (meson.source_root (), 'submodules', 'libtransmission', 'libtransmission'))
+ transmission_vapi = meson.get_compiler('vala').find_library('transmission', dirs: vapi_dir)
+-transmission_dep = declare_dependency(include_directories: [transmission_include], dependencies: [pthread_lib, b64_lib, utp_lib, miniupnpc_lib, dht_lib, natpmp_lib, curl_lib, crypto_lib, event_lib, zlib_lib, transmission_vapi, transmission_lib])
+\ No newline at end of file
++transmission_dep = declare_dependency(include_directories: [transmission_include], dependencies: [pthread_lib, b64_lib, utp_lib, miniupnpc_lib, dht_lib, natpmp_lib, curl_lib, crypto_lib, event_lib, zlib_lib, transmission_vapi, transmission_lib])
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 696bc52e4dee..67bc280e9a09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2775,6 +2775,8 @@ in
 
   fprintd = callPackage ../tools/security/fprintd { };
 
+  fragments = callPackage ../applications/networking/p2p/fragments { };
+
   franz = callPackage ../applications/networking/instant-messengers/franz { };
 
   freedroidrpg = callPackage ../games/freedroidrpg { };
