From: "Sven Keidel" <svenkeidel@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] moved wrapper declaration to preFixup
Date: Sun, 20 Jul 2014 19:17:47 +0000
Message-ID: <3327.patch.1a484c8ba203@nixpkgs.nixlore.dev>
In-Reply-To: <3327@nixpkgs.nixlore.dev>
References: <3327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3327/commits/1a484c8ba203c70fec3a0306e36e86808b385e5e
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/gpodder/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/gpodder/default.nix b/pkgs/applications/audio/gpodder/default.nix
index fb90fe622a93..5f5e551dcea1 100644
--- a/pkgs/applications/audio/gpodder/default.nix
+++ b/pkgs/applications/audio/gpodder/default.nix
@@ -23,8 +23,9 @@ in buildPythonPackage rec {
 
   checkPhase = "make unittest";
 
-  installPhase = ''
-    DESTDIR=/ PREFIX=$out make install
+  makeFlags = [ "DESTDIR=/" "PREFIX=$out" ];
+
+  preFixup = ''
     wrapProgram $out/bin/gpodder \
       ${optionalString (gpodderHome != "") "--set GPODDER_HOME ${gpodderHome}"} \
       ${optionalString (gpodderDownloadDir != "") "--set GPODDER_DOWNLOAD_DIR ${gpodderDownloadDir}"}
