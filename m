From: "Tristan Helmich" <tristan.helmich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] sonarr: init at 2.0.0.4146
Date: Wed, 20 Jul 2016 18:54:56 +0000
Message-ID: <17128.patch.73009b25e269@nixpkgs.nixlore.dev>
In-Reply-To: <17128@nixpkgs.nixlore.dev>
References: <17128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17128/commits/73009b25e26998a015915effcf45fc8e4208bf29
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sonarr/SQLite.dll.config.patch |  9 +++++
 pkgs/servers/sonarr/default.nix             | 39 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 3 files changed, 50 insertions(+)
 create mode 100644 pkgs/servers/sonarr/SQLite.dll.config.patch
 create mode 100644 pkgs/servers/sonarr/default.nix

diff --git a/pkgs/servers/sonarr/SQLite.dll.config.patch b/pkgs/servers/sonarr/SQLite.dll.config.patch
new file mode 100644
index 000000000000..fc94c1e62654
--- /dev/null
+++ b/pkgs/servers/sonarr/SQLite.dll.config.patch
@@ -0,0 +1,9 @@
+diff --git a/System.Data.SQLite.dll.config b/System.Data.SQLite.dll.config
+new file mode 100644
+index 0000000..fb8d8db
+--- /dev/null
++++ b/System.Data.SQLite.dll.config
+@@ -0,0 +1,3 @@
++<configuration>
++  <dllmap dll="sqlite3" target="libsqlite3.so" os="linux"/>
++</configuration>
diff --git a/pkgs/servers/sonarr/default.nix b/pkgs/servers/sonarr/default.nix
new file mode 100644
index 000000000000..aad2e5db4260
--- /dev/null
+++ b/pkgs/servers/sonarr/default.nix
@@ -0,0 +1,39 @@
+{ stdenv, fetchurl, mono, libmediainfo, sqlite, ... }:
+
+stdenv.mkDerivation rec {
+  name = "sonarr-${version}";
+  version = "2.0.0.4146";
+
+  src = fetchurl {
+    url = "http://download.sonarr.tv/v2/master/mono/NzbDrone.master.${version}.mono.tar.gz";
+    sha256 = "0hw6yzb8l549mzjq7hnnv12rl13hslaxhqy6hny6ky55rh3fj27y";
+  };
+
+  propagatedBuildInputs = [
+    mono
+    libmediainfo
+    sqlite
+  ];
+
+  patches = [
+    ./SQLite.dll.config.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace System.Data.SQLite.dll.config --replace libsqlite3.so ${sqlite.out}/lib/libsqlite3.so
+    substituteInPlace NzbDrone.Core.dll.config --replace libmediainfo.so ${libmediainfo}/lib/libmediainfo.so
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -r * $out/bin
+  '';
+
+  meta = {
+    description = "Sonarr - Smart PVR for newsgroup and bittorrent users";
+    homepage = https://sonarr.tv/;
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ stdenv.lib.maintainers.fadenb ];
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3e29fb13899..6a83ec0bc573 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3347,6 +3347,8 @@ in
 
   solvespace = callPackage ../applications/graphics/solvespace { };
 
+  sonarr = callPackage ../servers/sonarr { };
+
   sonata = callPackage ../applications/audio/sonata {
     inherit (python3Packages) buildPythonApplication python isPy3k dbus pygobject3 mpd2;
   };
