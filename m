From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/15] libsForQt5.phonon-backend-gstreamer: remove DESTDIR
Date: Mon, 30 Dec 2019 00:35:48 +0000
Message-ID: <76674.patch.0ea38bd65a37@nixpkgs.nixlore.dev>
In-Reply-To: <76674@nixpkgs.nixlore.dev>
References: <76674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76674/commits/0ea38bd65a3742026d0ecd948ebd8e5c2f4107ae
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally introduced in 128901e09fd7cdd8f1fd8af2753dba54bf86c0f1,
it no longer appears to be necessary.
---
 pkgs/development/libraries/phonon/backends/gstreamer.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/libraries/phonon/backends/gstreamer.nix b/pkgs/development/libraries/phonon/backends/gstreamer.nix
index d9267827e779..20723322c1db 100644
--- a/pkgs/development/libraries/phonon/backends/gstreamer.nix
+++ b/pkgs/development/libraries/phonon/backends/gstreamer.nix
@@ -52,10 +52,6 @@ stdenv.mkDerivation rec {
     qtx11extras
   ];
 
-  # cleanup: the build system creates (empty) $out/$out/share/icons (double prefix)
-  # if DESTDIR is unset
-  DESTDIR="/";
-
   nativeBuildInputs = [
     cmake
     pkgconfig
