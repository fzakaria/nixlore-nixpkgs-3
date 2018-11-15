From: "Brian Schroeder" <bts@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixnote2: fix window icon and themes
Date: Thu, 15 Nov 2018 14:50:28 +0000
Message-ID: <50404.patch.2deaa540c265@nixpkgs.nixlore.dev>
In-Reply-To: <50404@nixpkgs.nixlore.dev>
References: <50404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50404/commits/2deaa540c26558ad55936b134a422339b6ea4bbd
X-GitHub-Login: bts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This installs `theme.ini` into `shared` as described at baumgarr/nixnote2#320.
---
 pkgs/applications/misc/nixnote2/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/nixnote2/default.nix b/pkgs/applications/misc/nixnote2/default.nix
index 12f8c12b5864..145abfba5d5c 100644
--- a/pkgs/applications/misc/nixnote2/default.nix
+++ b/pkgs/applications/misc/nixnote2/default.nix
@@ -30,8 +30,9 @@ mkDerivation rec {
     substituteInPlace nixnote.cpp --replace 'tidyProcess.start("tidy' 'tidyProcess.start("${html-tidy}/bin/tidy'
   '';
 
-  postInstal = ''
+  postInstall = ''
     cp images/windowIcon.png $out/share/pixmaps/nixnote2.png
+    cp theme.ini $out/share/nixnote2/theme.ini
   '';
 
   meta = with stdenv.lib; {
