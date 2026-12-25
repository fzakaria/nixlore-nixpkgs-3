From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skawarePackages: use PKG_CONFIG when cross-compiling
Date: Fri, 25 Dec 2026 15:54:27 +0000
Message-ID: <607270.patch.b639cd6d6b21@nixpkgs.nixlore.dev>
In-Reply-To: <607270@nixpkgs.nixlore.dev>
References: <607270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607270/commits/b639cd6d6b21c71571b534e9b22134bbbf302ff2
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pass bare `--with-pkgconfig` in `build-skaware-package.nix` (skaware's
`configure` defaults to `${PKG_CONFIG:-pkg-config}`) and invoke
`$PKG_CONFIG` in `execline/default.nix` instead of bare `pkg-config`.

Assisted-by: Codex (gemini-4-neon)
---
 pkgs/development/skaware-packages/build-skaware-package.nix | 2 +-
 pkgs/development/skaware-packages/execline/default.nix      | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/skaware-packages/build-skaware-package.nix b/pkgs/development/skaware-packages/build-skaware-package.nix
index 76ec796c5f7b..51e8f7c5e5f1 100644
--- a/pkgs/development/skaware-packages/build-skaware-package.nix
+++ b/pkgs/development/skaware-packages/build-skaware-package.nix
@@ -90,7 +90,7 @@ lib.extendMkDerivation {
           "--with-sysdep-devurandom=yes"
           (if stdenv.hostPlatform.isDarwin then "--disable-shared" else "--enable-shared")
           # Use pkg-config
-          "--with-pkgconfig=pkg-config"
+          "--with-pkgconfig"
           "--enable-pkgconfig"
         ]
         # On Darwin, the target triplet from -dumpmachine includes version number,
diff --git a/pkgs/development/skaware-packages/execline/default.nix b/pkgs/development/skaware-packages/execline/default.nix
index 52a2902a3e2e..f87fd2a634b1 100644
--- a/pkgs/development/skaware-packages/execline/default.nix
+++ b/pkgs/development/skaware-packages/execline/default.nix
@@ -70,10 +70,10 @@ skawarePackages.buildPackage {
       -Wall -Wpedantic \
       -D "EXECLINEB_PATH()=\"$bin/bin/.execlineb-wrapped\"" \
       -D "EXECLINE_BIN_PATH()=\"$bin/bin\"" \
-      $(pkg-config --cflags libskarnet) \
+      $($PKG_CONFIG --cflags libskarnet) \
       -o "$bin/bin/execlineb" \
       ${./execlineb-wrapper.c} \
-      $(pkg-config --libs libskarnet)
+      $($PKG_CONFIG --libs libskarnet)
   '';
 
   # Write an execline script.
