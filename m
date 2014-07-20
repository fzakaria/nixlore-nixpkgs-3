From: "Sven Keidel" <svenkeidel@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use make install instead of setup.py directly.
Date: Sun, 20 Jul 2014 19:17:48 +0000
Message-ID: <3327.patch.75b3c9eb95e6@nixpkgs.nixlore.dev>
In-Reply-To: <3327@nixpkgs.nixlore.dev>
References: <3327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3327/commits/75b3c9eb95e616ec39794925e8e19409d9dcbdd0
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using setup.py results in the following error message:

    Missing file: share/applications/gpodder.desktop

    If you want to install, use "make install" instead of using
    setup.py directly. See the README file for more information.
---
 pkgs/applications/audio/gpodder/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/gpodder/default.nix b/pkgs/applications/audio/gpodder/default.nix
index 5f5e551dcea1..19dacf51e5f5 100644
--- a/pkgs/applications/audio/gpodder/default.nix
+++ b/pkgs/applications/audio/gpodder/default.nix
@@ -23,11 +23,12 @@ in buildPythonPackage rec {
 
   checkPhase = "make unittest";
 
-  makeFlags = [ "DESTDIR=/" "PREFIX=$out" ];
-
   preFixup = ''
     wrapProgram $out/bin/gpodder \
       ${optionalString (gpodderHome != "") "--set GPODDER_HOME ${gpodderHome}"} \
       ${optionalString (gpodderDownloadDir != "") "--set GPODDER_DOWNLOAD_DIR ${gpodderDownloadDir}"}
   '';
+
+  installPhase = "DESTDIR=/ PREFIX=$out make install";
+
 }
