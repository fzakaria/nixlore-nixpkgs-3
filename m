From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add retroarch 0.9.9
Date: Wed, 26 Jun 2013 11:28:50 +0000
Message-ID: <679.patch.1e7e9c583d2a@nixpkgs.nixlore.dev>
In-Reply-To: <679@nixpkgs.nixlore.dev>
References: <679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/679/commits/1e7e9c583d2aaecbe0e6e0c6eb4ed20755e07190
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/default.nix | 27 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/misc/emulators/retroarch/default.nix

diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
new file mode 100644
index 000000000000..a98e6db2db4b
--- /dev/null
+++ b/pkgs/misc/emulators/retroarch/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchurl, pkgconfig, which
+, SDL, mesa, alsaLib
+}:
+
+stdenv.mkDerivation rec {
+  name = "retroarch-0.9.9";
+
+  src = fetchurl {
+    url = "http://themaister.net/retroarch-dl/${name}.tar.gz";
+    sha256 = "08xlndpl14c4ccgp752ixx3a7ajf3xp93nawhinwxq0cw801prda";
+  };
+
+  buildInputs = [
+    pkgconfig which SDL mesa alsaLib
+  ];
+
+  preConfigure = ''
+    configureFlags="--global-config-dir=$out/etc"
+  '';
+
+  meta = {
+    description = "A cross-platform multi-system emulator";
+    homepage = "http://themaister.net/retroarch.html";
+    license = stdenv.lib.licenses.gpl3Plus;
+    platform = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 058833a13a8f..bf19d3e01c1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9474,6 +9474,8 @@ let
 
   putty = callPackage ../applications/networking/remote/putty { };
 
+  retroarch = callPackage ../misc/emulators/retroarch { };
+
   rssglx = callPackage ../misc/screensavers/rss-glx { };
 
   xlockmore = callPackage ../misc/screensavers/xlockmore { };
