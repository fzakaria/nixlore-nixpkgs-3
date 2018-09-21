From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rage: revert to using default patched pkg-config
Date: Fri, 21 Sep 2018 13:27:41 +0000
Message-ID: <47125.patch.f2d03030d885@nixpkgs.nixlore.dev>
In-Reply-To: <47125@nixpkgs.nixlore.dev>
References: <47125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47125/commits/f2d03030d885ed4e7fdaa5f2f598c75d8a093002
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/rage.nix | 32 +++++++++++++++++++++++++++-
 1 file changed, 31 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/enlightenment/rage.nix b/pkgs/desktops/enlightenment/rage.nix
index 5de225220733..8b3a3cfa6bc0 100644
--- a/pkgs/desktops/enlightenment/rage.nix
+++ b/pkgs/desktops/enlightenment/rage.nix
@@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     meson
     ninja
-    (pkgconfig.override { vanilla = true; })
+    pkgconfig
+    #(pkgconfig.override { vanilla = true; })
     wrapGAppsHook
   ];
 
@@ -26,6 +27,35 @@ stdenv.mkDerivation rec {
     pcre
   ];
 
+  # It seems that currently meson and vanilla pkg-config does work
+  # well, or there is a bug in rage related to them. For now revert to
+  # the default pkg-config (which is patched to disable resolving
+  # private requirements, used by EFL) and explicitly list the include
+  # directories that cannot be found because of that. See also
+  # https://github.com/NixOS/nixpkgs/pull/28477
+  NIX_CFLAGS_COMPILE = [
+    "-I${efl}/include/efl-1"
+    "-I${efl}/include/eina-1"
+    "-I${efl}/include/eina-1/eina"
+    "-I${efl}/include/eet-1"
+    "-I${efl}/include/emile-1"
+    "-I${efl}/include/evas-1"
+    "-I${efl}/include/eo-1"
+    "-I${efl}/include/ecore-1"
+    "-I${efl}/include/ecore-evas-1"
+    "-I${efl}/include/ecore-file-1"
+    "-I${efl}/include/ecore-input-1"
+    "-I${efl}/include/ecore-imf-1"
+    "-I${efl}/include/ecore-con-1"
+    "-I${efl}/include/edje-1"
+    "-I${efl}/include/eldbus-1"
+    "-I${efl}/include/efreet-1"
+    "-I${efl}/include/ethumb-client-1"
+    "-I${efl}/include/ethumb-1"
+    "-I${efl}/include/emotion-1"
+    "-I${efl}/include/eio-1"
+  ];
+
   meta = {
     description = "Video + Audio player along the lines of mplayer";
     homepage = http://enlightenment.org/;
