From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gittyup: switch to vendored libssh2
Date: Mon, 14 Dec 2026 22:56:23 +0000
Message-ID: <602539.patch.8b274bbc0501@nixpkgs.nixlore.dev>
In-Reply-To: <602539@nixpkgs.nixlore.dev>
References: <602539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602539/commits/8b274bbc0501f367693086a908e010440d3c9619
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the git2 binary was also removed, as it is unused anywhere in the source
code
---
 pkgs/by-name/gi/gittyup/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gittyup/package.nix b/pkgs/by-name/gi/gittyup/package.nix
index b29a30e40e2f..97b405cddcf9 100644
--- a/pkgs/by-name/gi/gittyup/package.nix
+++ b/pkgs/by-name/gi/gittyup/package.nix
@@ -5,7 +5,6 @@
   cmake,
   cmark,
   git,
-  libssh2,
   lua5_4,
   hunspell,
   ninja,
@@ -37,7 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
       (cmakeBool "USE_SYSTEM_HUNSPELL" true)
       # upstream uses its own fork of libgit2 as of 1.2.2, however this may change in the future
       # (cmakeBool "USE_SYSTEM_LIBGIT2" true)
-      (cmakeBool "USE_SYSTEM_LIBSSH2" true)
+      # uses the upstream, but libgit2 can't find it if not vendored
+      (cmakeBool "USE_SYSTEM_LIBSSH2" false)
       (cmakeBool "USE_SYSTEM_LUA" true)
       (cmakeBool "USE_SYSTEM_OPENSSL" true)
       (cmakeBool "ENABLE_UPDATE_OVER_GUI" false)
@@ -55,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     cmark
     git
     hunspell
-    libssh2
     lua5_4
     openssl
     qt6.qtbase
@@ -65,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # Those are not program libs, just some Qt5 libs that the build system leaks for some reason
     rm -rf $out/{include,lib}
+    rm -f $out/bin/git2
   '';
 
   meta = {
