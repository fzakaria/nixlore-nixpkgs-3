From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zsh-autoenv: nitpicks
Date: Tue, 13 Feb 2018 13:48:15 +0000
Message-ID: <34932.patch.216263c8f871@nixpkgs.nixlore.dev>
In-Reply-To: <34932@nixpkgs.nixlore.dev>
References: <34932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34932/commits/216263c8f871fbd1527acb33fa263fb6b67b2f35
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/zsh-autoenv/default.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/zsh-autoenv/default.nix b/pkgs/tools/misc/zsh-autoenv/default.nix
index ea3bd6a70389..492b72a176ed 100644
--- a/pkgs/tools/misc/zsh-autoenv/default.nix
+++ b/pkgs/tools/misc/zsh-autoenv/default.nix
@@ -1,13 +1,18 @@
-{stdenv, fetchFromGitHub, bash}: stdenv.mkDerivation rec {
+{ stdenv, fetchFromGitHub, bash }:
+
+stdenv.mkDerivation rec {
   name = "zsh-autoenv-${version}";
   version = "2017-12-16";
+
   src = fetchFromGitHub {
     owner = "Tarrasch";
     repo = "zsh-autoenv";
     rev = "2c8cfbcea8e7286649840d7ec98d7e9d5e1d45a0";
     sha256 = "004svkfzhc3ab6q2qvwzgj36wvicg5bs8d2gcibx6adq042di7zj";
   };
-  buildPhase = "true";
+
+  buildPhase = ":";
+
   installPhase = ''
     mkdir -p $out/{bin,share}
     cp -R $src $out/share/zsh-autoenv
@@ -20,8 +25,9 @@
     SCRIPT
     chmod +x $out/bin/zsh-autoenv-share
   '';
-  meta = {
-    description = "zsh-autoenv automatically sources whitelisted .autoenv.zsh files";
+
+  meta = with stdenv.lib; {
+    description = "Automatically sources whitelisted .autoenv.zsh files";
     longDescription = ''
       zsh-autoenv automatically sources (known/whitelisted)
       .autoenv.zsh files, typically used in project root directories.
