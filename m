From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokerth: init at 1.1.1
Date: Sat, 05 Dec 2015 11:38:31 +0000
Message-ID: <11482.patch.b6a5e8e6b43b@nixpkgs.nixlore.dev>
In-Reply-To: <11482@nixpkgs.nixlore.dev>
References: <11482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11482/commits/b6a5e8e6b43b507ad9ba028433d7436436b4ce5e
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pokerth/default.nix  | 26 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/games/pokerth/default.nix

diff --git a/pkgs/games/pokerth/default.nix b/pkgs/games/pokerth/default.nix
new file mode 100644
index 000000000000..642b65d70a26
--- /dev/null
+++ b/pkgs/games/pokerth/default.nix
@@ -0,0 +1,26 @@
+{ stdenv, fetchurl, qt4, protobuf, boost, zlib, curl, libgcrypt, gsasl, SDL,
+sqlite, tinyxml }:
+
+stdenv.mkDerivation rec {
+    version = "1.1.1";
+    name = "pokerth-${version}";
+
+    src = fetchurl {
+        url = "http://downloads.sourceforge.net/project/pokerth/pokerth/1.1/PokerTH-${version}-src.tar.bz2";
+        sha256 = "123k6nji84nl6a6qbfhdnx1hsjmisd8jkvl9dpyr5prggn4d7rmg";
+    };
+
+    buildInputs = [ qt4 protobuf boost zlib curl libgcrypt gsasl SDL sqlite tinyxml ];
+
+    configurePhase = ''
+        export BOOST_LIBS_PATH=${boost}/lib/
+        qmake PREFIX=$out pokerth.pro
+    '';
+
+    meta = with stdenv.lib; {
+        description = "Open Source Poker Game";
+# homepage = http://xmoto.tuxfamily.org;
+        maintainers = with maintainers; [ matthiasbeyer ];
+        platforms = platforms.linux;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe50da49b0ec..ff57422fd4a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14107,6 +14107,8 @@ let
 
   planetary_annihilation = callPackage ../games/planetaryannihilation { };
 
+  pokerth = callPackage ../games/pokerth { };
+
   pong3d = callPackage ../games/pong3d { };
 
   prboom = callPackage ../games/prboom { };
