From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] frei0r: fix postInstall
Date: Fri, 03 May 2019 21:37:01 +0000
Message-ID: <60896.patch.b183870150b7@nixpkgs.nixlore.dev>
In-Reply-To: <60896@nixpkgs.nixlore.dev>
References: <60896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60896/commits/b183870150b7303c5688be2a03f7c9f7450791f4
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/frei0r/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/frei0r/default.nix b/pkgs/development/libraries/frei0r/default.nix
index 7cb5acf5266a..17775e901345 100644
--- a/pkgs/development/libraries/frei0r/default.nix
+++ b/pkgs/development/libraries/frei0r/default.nix
@@ -12,11 +12,11 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoconf pkgconfig ];
   buildInputs = [ cairo opencv ];
 
-  postInstall = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin ''
+  postInstall = stdenv.lib.optionalString stdenv.hostPlatform.isDarwin '''
     for f in $out/lib/frei0r-1/*.so* ; do
       ln -s $f "${f%.*}.dylib"
     done
-  '';
+  ''';
 
   meta = with stdenv.lib; {
     homepage = https://frei0r.dyne.org;
