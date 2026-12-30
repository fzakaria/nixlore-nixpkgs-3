From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hsetroot: 1.0.5 -> 1.1.0
Date: Wed, 30 Dec 2026 06:41:28 +0000
Message-ID: <609314.patch.5806b67e5c4e@nixpkgs.nixlore.dev>
In-Reply-To: <609314@nixpkgs.nixlore.dev>
References: <609314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609314/commits/5806b67e5c4ec76ddc6597c1b7bc2a7c6e962897
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (model: Claude Sonnet 5.6)
---
 pkgs/by-name/hs/hsetroot/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/hs/hsetroot/package.nix b/pkgs/by-name/hs/hsetroot/package.nix
index b16fd3225385..e79034b4436c 100644
--- a/pkgs/by-name/hs/hsetroot/package.nix
+++ b/pkgs/by-name/hs/hsetroot/package.nix
@@ -6,17 +6,19 @@
   imlib2,
   libx11,
   libxinerama,
+  libxrandr,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hsetroot";
-  version = "1.0.5";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "himdel";
     repo = "hsetroot";
     rev = finalAttrs.version;
-    sha256 = "1jbk5hlxm48zmjzkaq5946s58rqwg1v1ds2sdyd2ba029hmvr722";
+    hash = "sha256-+afEdhj5bVcDGeqNyOMema0wvpFvp+L5tlGRcZveFgY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -24,22 +26,23 @@ stdenv.mkDerivation (finalAttrs: {
     imlib2
     libx11
     libxinerama
+    libxrandr
   ];
 
-  postPatch = lib.optionalString (!stdenv.cc.isGNU) ''
-    sed -i -e '/--no-as-needed/d' Makefile
-  '';
-
   makeFlags = [ "PREFIX=$(out)" ];
 
   preInstall = ''
     mkdir -p "$out/bin"
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Allows you to compose wallpapers ('root pixmaps') for X";
     homepage = "https://github.com/himdel/hsetroot";
     license = lib.licenses.gpl2Plus;
+    mainProgram = "hsetroot";
     platforms = lib.platforms.unix;
   };
 })
