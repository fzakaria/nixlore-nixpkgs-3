From: "leotaku" <34915973+leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpdris2: add missing gdk-pixbuf to buildInputs
Date: Mon, 09 Dec 2019 01:35:39 +0000
Message-ID: <75321.patch.e884b38ad4cc@nixpkgs.nixlore.dev>
In-Reply-To: <75321@nixpkgs.nixlore.dev>
References: <75321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75321/commits/e884b38ad4cca396a42bd39a943b2501261400d4
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to properly import `Notify` from `libnotify`, `gobject-introspection` seemingly also needs `gdk-pixbuf`.

Also add gdk-pixbuf to function arguments

Restore alphabetical order of buildInputs
---
 pkgs/tools/audio/mpdris2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/audio/mpdris2/default.nix b/pkgs/tools/audio/mpdris2/default.nix
index 0dbdcd7d25a3..8e70717b7d90 100644
--- a/pkgs/tools/audio/mpdris2/default.nix
+++ b/pkgs/tools/audio/mpdris2/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , autoreconfHook
 , fetchFromGitHub
+, gdk-pixbuf
 , glib
 , gobject-introspection
 , intltool
@@ -34,6 +35,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   buildInputs = [
+    gdk-pixbuf
     glib
     libnotify
   ];
