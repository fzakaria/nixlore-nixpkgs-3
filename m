From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] global: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:21:11 +0000
Message-ID: <605490.patch.5bbae8f90898@nixpkgs.nixlore.dev>
In-Reply-To: <605490@nixpkgs.nixlore.dev>
References: <605490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605490/commits/5bbae8f9089842453c8200d908fcc2aae6e3c705
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/gl/global/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gl/global/package.nix b/pkgs/by-name/gl/global/package.nix
index 447c653a1ea8..3018e3aef170 100644
--- a/pkgs/by-name/gl/global/package.nix
+++ b/pkgs/by-name/gl/global/package.nix
@@ -5,6 +5,7 @@
   stdenv,
   libtool,
   makeWrapper,
+  bashNonInteractive,
   coreutils,
   ctags,
   ncurses,
@@ -34,12 +35,16 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     libtool
     makeWrapper
   ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of globash, htags-server and the gtags scripts
     ncurses
     sqlite
   ];
