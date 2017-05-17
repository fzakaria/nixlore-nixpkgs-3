From: "midchildan" <midchildan+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mikutter: Update dependencies
Date: Wed, 17 May 2017 10:11:43 +0000
Message-ID: <25852.patch.e3c2adef7772@nixpkgs.nixlore.dev>
In-Reply-To: <25852@nixpkgs.nixlore.dev>
References: <25852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25852/commits/e3c2adef7772d73718ad5b7ea5d8901397659760
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/mikutter/default.nix         |  2 +-
 .../instant-messengers/mikutter/shell.nix           | 13 ++-----------
 2 files changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/mikutter/default.nix b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
index df236fe86076..08d42d9ecb98 100644
--- a/pkgs/applications/networking/instant-messengers/mikutter/default.nix
+++ b/pkgs/applications/networking/instant-messengers/mikutter/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, makeWrapper
+{ stdenv, fetchurl
 , bundlerEnv, ruby, pkgconfig
 , alsaUtils, libnotify, which, wrapGAppsHook, gtk2
 }:
diff --git a/pkgs/applications/networking/instant-messengers/mikutter/shell.nix b/pkgs/applications/networking/instant-messengers/mikutter/shell.nix
index d752d6796c5d..efa57175b237 100644
--- a/pkgs/applications/networking/instant-messengers/mikutter/shell.nix
+++ b/pkgs/applications/networking/instant-messengers/mikutter/shell.nix
@@ -5,21 +5,12 @@ pkgs.stdenv.mkDerivation {
   buildInputs = with pkgs; [
     bundix
     bundler
-    pkgconfig
-    ruby
-    gdk_pixbuf
-    gtk2
-    xorg.libXdmcp
-    pcre
-    pthread_stubs
   ];
 
-  # the below must be set for the gtk2 gem to find gdkkeysyms.h
-  CFLAGS = "-I${pkgs.gtk2.dev}/include/gtk-2.0 -I/non-existent-path";
-
   shellHook = ''
     truncate --size 0 Gemfile.lock
-    bundle install --path=vendor/bundle
+    bundle lock
+    bundle package --path=vendor/bundle --no-install
     rm -rf vendor .bundle
     bundix -d
   '';
