From: "Aaron Son" <aaron@snapchat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openjdk: Keep {include,man} in $out/lib/opendjk.
Date: Wed, 31 Aug 2016 03:14:17 +0000
Message-ID: <18140.patch.1ef231c22535@nixpkgs.nixlore.dev>
In-Reply-To: <18140@nixpkgs.nixlore.dev>
References: <18140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18140/commits/1ef231c22535d401a1ecfdfb8ef0db6072721dc4
X-GitHub-Login: reltuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a standard layout that some JDK consumers expect.
---
 pkgs/development/compilers/openjdk/8.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/8.nix b/pkgs/development/compilers/openjdk/8.nix
index 6344b96db33e..2ef7d9ebf738 100644
--- a/pkgs/development/compilers/openjdk/8.nix
+++ b/pkgs/development/compilers/openjdk/8.nix
@@ -122,16 +122,17 @@ let
 
       cp -av build/*/images/j2sdk-image/* $out/lib/openjdk
 
-      # Move some stuff to top-level.
-      mv $out/lib/openjdk/include $out/include
-      mv $out/lib/openjdk/man $out/share/man
+      # Remove some broken manpages.
+      rm -rf $out/lib/openjdk/man/ja*
+
+      # Mirror some stuff in top-level.
+      mkdir $out/include $out/share/man
+      ln -s $out/lib/openjdk/include/* $out/include
+      ln -s $out/lib/openjdk/man/* $out/share/man
 
       # jni.h expects jni_md.h to be in the header search path.
       ln -s $out/include/linux/*_md.h $out/include/
 
-      # Remove some broken manpages.
-      rm -rf $out/share/man/ja*
-
       # Remove crap from the installation.
       rm -rf $out/lib/openjdk/demo $out/lib/openjdk/sample
 
