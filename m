From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] frei0r: fix postInstall
Date: Fri, 03 May 2019 21:37:02 +0000
Message-ID: <60896.patch.b5205c6f54cb@nixpkgs.nixlore.dev>
In-Reply-To: <60896@nixpkgs.nixlore.dev>
References: <60896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60896/commits/b5205c6f54cbd65ccdae205d4243ebd670641da8
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/frei0r/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/frei0r/default.nix b/pkgs/development/libraries/frei0r/default.nix
index 17775e901345..cdeddd82b71d 100644
--- a/pkgs/development/libraries/frei0r/default.nix
+++ b/pkgs/development/libraries/frei0r/default.nix
@@ -12,11 +12,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoconf pkgconfig ];
   buildInputs = [ cairo opencv ];
 
-  postInstall = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin '''
+  postInstall = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin ''
     for f in $out/lib/frei0r-1/*.so* ; do
-      ln -s $f "${f%.*}.dylib"
+      ln -s $f "''${f%.*}.dylib"
     done
-  ''';
+  '';
 
   meta = with stdenv.lib; {
     homepage = https://frei0r.dyne.org;
