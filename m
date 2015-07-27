From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] eclipses: do not recurse into plugins.nix
Date: Mon, 27 Jul 2015 21:05:51 +0000
Message-ID: <9020.patch.aa6f7e3281b8@nixpkgs.nixlore.dev>
In-Reply-To: <9020@nixpkgs.nixlore.dev>
References: <9020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9020/commits/aa6f7e3281b844585e8b847885220c214e9b218e
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not really make sense to install the plugin packages directly as
they are intended for use with `eclipseWithPlugins`. Therefore it is
best not to present them to users as such.
---
 pkgs/applications/editors/eclipse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 0f7c2a8f9d9e..f4dc74951b4a 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -3,7 +3,7 @@
 , glib, gtk, libXtst, jre
 , webkitgtk2 ? null  # for internal web browser
 , buildEnv, writeText, runCommand
-, recurseIntoAttrs, callPackage
+, callPackage
 }:
 
 assert stdenv ? glibc;
@@ -372,6 +372,6 @@ in {
         ln -s ${eclipse}/share $out/
       '';
 
-  plugins = recurseIntoAttrs (callPackage ./plugins.nix { });
+  plugins = callPackage ./plugins.nix { };
 
 }
