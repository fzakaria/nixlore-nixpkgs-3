From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] typora: dont disable GApp wrapping, needed to avoid crashing
Date: Thu, 28 Feb 2019 16:22:42 +0000
Message-ID: <56533.patch.5da7ee19e0b0@nixpkgs.nixlore.dev>
In-Reply-To: <56533@nixpkgs.nixlore.dev>
References: <56533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56533/commits/5da7ee19e0b0e298307e3db762a994ab29651b01
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Touchup script.
---
 pkgs/applications/editors/typora/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/typora/default.nix b/pkgs/applications/editors/typora/default.nix
index 158c191cdf0a..b24536ac94e8 100644
--- a/pkgs/applications/editors/typora/default.nix
+++ b/pkgs/applications/editors/typora/default.nix
@@ -15,16 +15,12 @@ stdenv.mkDerivation rec {
 
   unpackPhase = "dpkg-deb -x $src .";
 
-  dontWrapGApps = true;
-
   installPhase = ''
-    mkdir -p $out/bin $out/share/typora
+    mkdir -p $out/bin $out/share
     {
       cd usr
-      mv share/typora/resources/app/* $out/share/typora
-      mv share/applications $out/share
-      mv share/icons $out/share
-      mv share/doc $out/share
+      mv share/typora/resources/app $out/share/typora
+      mv share/{applications,icons,doc} $out/share/
     }
 
     makeWrapper ${electron_3}/bin/electron $out/bin/typora \
