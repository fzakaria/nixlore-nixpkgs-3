From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tabbed: add patch support
Date: Wed, 29 Jun 2016 19:47:33 +0000
Message-ID: <16606.patch.2c44e0410c71@nixpkgs.nixlore.dev>
In-Reply-To: <16606@nixpkgs.nixlore.dev>
References: <16606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16606/commits/2c44e0410c716f174011fae8718d1328f2fa6a66
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suckless tools encourage patching, along with config.h modification. Allow
users to provide their own patches.
---
 pkgs/applications/window-managers/tabbed/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/tabbed/default.nix b/pkgs/applications/window-managers/tabbed/default.nix
index 80c2a5705a75..279ba68eae8b 100644
--- a/pkgs/applications/window-managers/tabbed/default.nix
+++ b/pkgs/applications/window-managers/tabbed/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchgit, xproto, libX11, enableXft, libXft, customConfig ? null }:
+{stdenv, fetchgit, xproto, libX11, libXft, customConfig ? null, patches ? [] }:
 
 with stdenv.lib;
 
@@ -11,15 +11,17 @@ stdenv.mkDerivation rec {
     sha256 = "1fiv57g3jnlhnb6zrzl3n6lnpn2s9s0sd7bcv7r1nb3grwy7icri";
   };
 
+  inherit patches;
+
   postPatch = stdenv.lib.optionalString (customConfig != null) ''
     cp ${builtins.toFile "config.h" customConfig} ./config.h
   '';
 
   buildInputs = [ xproto libX11 libXft ];
 
-  preInstall = ''
-    export makeFlags="PREFIX=$out"
-  '';
+  makeFlags = [
+    "PREFIX=$(out)"
+  ];
 
   meta = {
     homepage = http://tools.suckless.org/tabbed;
