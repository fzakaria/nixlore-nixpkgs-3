From: "Andrey Trachenko" <goodrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] simavr: fix RPATH to include own libraries
Date: Tue, 24 May 2016 21:37:57 +0000
Message-ID: <15681.patch.ff64c9db060d@nixpkgs.nixlore.dev>
In-Reply-To: <15681@nixpkgs.nixlore.dev>
References: <15681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15681/commits/ff64c9db060dcab3bac43f17c1f65377107488b3
X-GitHub-Login: goodrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/simavr/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/simavr/default.nix b/pkgs/development/tools/simavr/default.nix
index 8eaeb8036258..7a9484930484 100644
--- a/pkgs/development/tools/simavr/default.nix
+++ b/pkgs/development/tools/simavr/default.nix
@@ -5,6 +5,10 @@ stdenv.mkDerivation rec {
   version = "1.3";
   enableParallelBuilding = true;
 
+  libPath = stdenv.lib.makeLibraryPath [
+    libelf
+  ];
+
   src = fetchurl {
     url = "https://github.com/buserror/simavr/archive/v${version}.tar.gz";
     sha1 = "b1a875fb23ad819545bcb1889e5fb5470deb09c5";
@@ -18,6 +22,10 @@ stdenv.mkDerivation rec {
   buildFlags = "AVR_ROOT=${avrgcclibc}/avr SIMAVR_VERSION=${version}";
   installFlags = buildFlags + " DESTDIR=$(out)";
 
+  postFixup = ''
+    patchelf --set-rpath "$libPath:$out/lib" "$out/bin/simavr"
+  '';
+
   buildInputs = [ makeWrapper which git avrgcclibc libelf pkgconfig freeglut mesa ];
 
   sourceRoot = ".";
