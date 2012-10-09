From: "Song Wenwu" <iyzsong@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/15] Add retroarch 0.9.7
Date: Tue, 09 Oct 2012 10:13:47 +0000
Message-ID: <142.patch.2b0928f3b709@nixpkgs.nixlore.dev>
In-Reply-To: <142@nixpkgs.nixlore.dev>
References: <142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142/commits/2b0928f3b7093af5f30479f379d9bc3c057f76c4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/default.nix | 25 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/misc/emulators/retroarch/default.nix

diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
new file mode 100644
index 000000000000..d29e1bed65ab
--- /dev/null
+++ b/pkgs/misc/emulators/retroarch/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchurl, which, pkgconfig
+, SDL, openal, libXv, mesa
+}:
+
+stdenv.mkDerivation rec {
+  name = "retroarch-0.9.7";
+
+  src = fetchurl {
+    url = "http://themaister.net/retroarch-dl/${name}.tar.gz";
+    sha256 = "1xknz9m3s94m7g645jmszn0x3ihsljk57mk672l60mkplsnxkdvm";
+  };
+
+  preInstall = ''
+    sed -i 's:$(DESTDIR)/etc:$(PREFIX)/etc:g' Makefile
+  '';
+
+  buildInputs = [
+    libXv mesa SDL openal which pkgconfig
+  ];
+
+  meta = {
+    description = "A multi-system emulator for Linux, Windows, Mac OS X and *BSD";
+    license = "GPLv3+";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90a6d8688114..beff447e9382 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1385,6 +1385,8 @@ let
 
   replace = callPackage ../tools/text/replace { };
 
+  retroarch = callPackage ../misc/emulators/retroarch {};
+
   rdiff_backup = callPackage ../tools/backup/rdiff-backup { };
 
   ripmime = callPackage ../tools/networking/ripmime {};
