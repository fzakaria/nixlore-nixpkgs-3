From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libtorrent-rasterbar: 1.1.11 -> 1.2.1
Date: Thu, 22 Aug 2019 16:08:50 +0000
Message-ID: <67264.patch.0da92fd2956f@nixpkgs.nixlore.dev>
In-Reply-To: <67264@nixpkgs.nixlore.dev>
References: <67264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67264/commits/0da92fd2956fe31b66f5a7e63d5938485d3b7ee3
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libtorrent-rasterbar/default.nix          | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/libtorrent-rasterbar/default.nix b/pkgs/development/libraries/libtorrent-rasterbar/default.nix
index 046229e8f1d7..709d3d981929 100644
--- a/pkgs/development/libraries/libtorrent-rasterbar/default.nix
+++ b/pkgs/development/libraries/libtorrent-rasterbar/default.nix
@@ -1,9 +1,9 @@
-{ stdenv, lib, fetchFromGitHub, pkgconfig, automake, autoconf
-, zlib, boost, openssl, libtool, python, libiconv, geoip, ncurses
+{ stdenv, lib, fetchFromGitHub, pkgconfig, autoreconfHook
+, zlib, boost, openssl, python, libiconv, geoip, ncurses
 }:
 
 let
-  version = "1.1.11";
+  version = "1.2.1";
   formattedVersion = lib.replaceChars ["."] ["_"] version;
 
   # Make sure we override python, so the correct version is chosen
@@ -11,19 +11,23 @@ let
   boostPython = boost.override { enablePython = true; inherit python; };
 
 in stdenv.mkDerivation {
-  name = "libtorrent-rasterbar-${version}";
+  pname = "libtorrent-rasterbar";
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "arvidn";
     repo = "libtorrent";
-    rev = "libtorrent_${formattedVersion}";
-    sha256 = "0nwdsv6d2gkdsh7l5a46g6cqx27xwh3msify5paf02l1qzjy4s5l";
+    rev = "libtorrent-${formattedVersion}";
+    sha256 = "0sl7gq6a98w4ksq92w3ywkqachrpbwlbmhazgvlcncik7bq1gkjj";
   };
 
+  preAutoreconf = ''
+    install -Dm444 m4/config.rpath -t build-aux
+  '';
+
   enableParallelBuilding = true;
-  nativeBuildInputs = [ automake autoconf libtool pkgconfig ];
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
   buildInputs = [ boostPython openssl zlib python libiconv geoip ncurses ];
-  preConfigure = "./autotool.sh";
 
   postInstall = ''
     moveToOutput "include" "$dev"
@@ -42,8 +46,8 @@ in stdenv.mkDerivation {
   ];
 
   meta = with stdenv.lib; {
-    homepage = "https://libtorrent.org/";
     description = "A C++ BitTorrent implementation focusing on efficiency and scalability";
+    homepage = "https://libtorrent.org/";
     license = licenses.bsd3;
     maintainers = [ maintainers.phreedom ];
     platforms = platforms.unix;
