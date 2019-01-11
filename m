From: "gnidorah" <gnidorah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamemus: init at 2017-12-03
Date: Fri, 11 Jan 2019 17:55:52 +0000
Message-ID: <53811.patch.f24b4e6fb4fd@nixpkgs.nixlore.dev>
In-Reply-To: <53811@nixpkgs.nixlore.dev>
References: <53811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53811/commits/f24b4e6fb4fdaf9c1b0f40837b34b5334565fdde
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/gamemus/default.nix       | 37 ++++++++++++++++++++++
 pkgs/tools/audio/gamemus/libgamecommon.nix | 24 ++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 ++
 3 files changed, 63 insertions(+)
 create mode 100644 pkgs/tools/audio/gamemus/default.nix
 create mode 100644 pkgs/tools/audio/gamemus/libgamecommon.nix

diff --git a/pkgs/tools/audio/gamemus/default.nix b/pkgs/tools/audio/gamemus/default.nix
new file mode 100644
index 000000000000..747e0b3d0473
--- /dev/null
+++ b/pkgs/tools/audio/gamemus/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, boost, callPackage
+, pkgconfig, xmlto, docbook_xsl, portaudio }:
+
+let
+  libgamecommon = callPackage ./libgamecommon.nix {};
+in stdenv.mkDerivation rec {
+  name = "gamemus-${version}";
+  version = "2017-12-03";
+
+  src = fetchFromGitHub {
+    owner = "Malvineous";
+    repo = "libgamemusic";
+    rev = "ddf1d4849d156cbc8c457fb8283dba9169d8153c";
+    sha256 = "0r3h3zvgwmfj5lh68dqsixrkvfb5hja8v0k07hpzj4372iygmgac";
+  };
+
+  doCheck = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    autoreconfHook pkgconfig xmlto docbook_xsl libgamecommon
+  ];
+  buildInputs = [ boost portaudio ];
+
+  configureFlags = [
+    "--with-boost-libdir=${boost}/lib"
+    "--disable-shared"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "Utility to read, write and convert DOS game music files";
+    homepage = http://www.shikadi.net/camoto/manpage/gamemus;
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ gnidorah ];
+  };
+}
diff --git a/pkgs/tools/audio/gamemus/libgamecommon.nix b/pkgs/tools/audio/gamemus/libgamecommon.nix
new file mode 100644
index 000000000000..8e8c1aa28671
--- /dev/null
+++ b/pkgs/tools/audio/gamemus/libgamecommon.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchFromGitHub, autoreconfHook, boost }:
+
+stdenv.mkDerivation rec {
+  name = "libgamecommon-${version}";
+  version = "2017-12-02";
+
+  src = fetchFromGitHub {
+    owner = "Malvineous";
+    repo = "libgamecommon";
+    rev = "e6c4ff86b6fb8ef73d8fa8898541447a610e10c7";
+    sha256 = "0b3v1c484sj8bczrqcgmxprd2nypz5d4f7775439dcpjkx8l8rsp";
+  };
+
+  doCheck = true;
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ autoreconfHook ];
+  buildInputs = [ boost ];
+
+  configureFlags = [
+    "--with-boost-libdir=${boost}/lib"
+    "--disable-shared"
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7961a049a9a0..e0377aac5f4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -735,6 +735,8 @@ in
 
   gamecube-tools = callPackage ../development/tools/gamecube-tools { };
 
+  gamemus = callPackage ../tools/audio/gamemus { };
+
   gams = callPackage ../tools/misc/gams {
     licenseFile = config.gams.licenseFile or null;
     optgamsFile = config.gams.optgamsFile or null;
