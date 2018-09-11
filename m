From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox: provide clang configure flags on i686
Date: Tue, 11 Sep 2018 08:32:18 +0000
Message-ID: <46511.patch.acf4a4eff315@nixpkgs.nixlore.dev>
In-Reply-To: <46511@nixpkgs.nixlore.dev>
References: <46511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46511/commits/acf4a4eff315a52d8f9c944a167ecb373bc1fdf9
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the upgrade to firefox 62 clang flags are now required on i686.
---
 pkgs/applications/networking/browsers/firefox/common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index b99efbe2d403..20ef19f0b556 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -152,8 +152,7 @@ stdenv.mkDerivation (rec {
     "--enable-default-toolkit=cairo-gtk${if gtk3Support then "3" else "2"}"
   ]
   ++ lib.optional (lib.versionOlder version "61") "--enable-system-hunspell"
-  ++ lib.optionals (lib.versionAtLeast version "56" && !stdenv.hostPlatform.isi686) [
-    # on i686-linux: --with-libclang-path is not available in this configuration
+  ++ lib.optionals (lib.versionAtLeast version "56") [
     "--with-libclang-path=${llvmPackages.libclang}/lib"
     "--with-clang-path=${llvmPackages.clang}/bin/clang"
   ]
