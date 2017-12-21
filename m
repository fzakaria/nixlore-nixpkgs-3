From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Revert "firefox: fixup build on i686-linux after 56.x update"
Date: Thu, 21 Dec 2017 21:54:02 +0000
Message-ID: <32956.patch.3682eafc81ff@nixpkgs.nixlore.dev>
In-Reply-To: <32956@nixpkgs.nixlore.dev>
References: <32956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32956/commits/3682eafc81ff7e687d6466efc9ba59ae6d22dd15
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the configure phase fails on i686-linux.

This reverts commit e067d26f43c2b798db692e329afc074b79acf086.
---
 pkgs/applications/networking/browsers/firefox/common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index c035a17d03c3..919db1507887 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -126,8 +126,7 @@ stdenv.mkDerivation (rec {
     "--disable-gconf"
     "--enable-default-toolkit=cairo-gtk${if gtk3Support then "3" else "2"}"
   ]
-  ++ lib.optionals (stdenv.lib.versionAtLeast version "56" && !stdenv.hostPlatform.isi686) [
-    # on i686-linux: --with-libclang-path is not available in this configuration
+  ++ lib.optionals (stdenv.lib.versionAtLeast version "56") [
     "--with-libclang-path=${llvmPackages.clang-unwrapped}/lib"
     "--with-clang-path=${llvmPackages.clang}/bin/clang"
   ]
