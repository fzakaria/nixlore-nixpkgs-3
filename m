From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zpaqfranz: build with the upstream Makefile
Date: Wed, 30 Dec 2026 06:43:42 +0000
Message-ID: <609319.patch.37ce5719a0d7@nixpkgs.nixlore.dev>
In-Reply-To: <609319@nixpkgs.nixlore.dev>
References: <609319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609319/commits/37ce5719a0d715486d17fc293d34e57d7c8feccf
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/zp/zpaqfranz/package.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/zp/zpaqfranz/package.nix b/pkgs/by-name/zp/zpaqfranz/package.nix
index e9d323733fbe..e4aa972a6881 100644
--- a/pkgs/by-name/zp/zpaqfranz/package.nix
+++ b/pkgs/by-name/zp/zpaqfranz/package.nix
@@ -24,21 +24,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
-  buildPhase = ''
-    runHook preBuild
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
-    eval $CXX $CXXFLAGS $CPPFLAGS $LDFLAGS -Dunix zpaqfranz.cpp -o zpaqfranz -pthread
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 zpaqfranz -t $out/bin/
+  postInstall = ''
+    # The "dir" alias collides with coreutils.
+    rm $out/bin/dir
     installManPage man/zpaqfranz.1
-
-    runHook postInstall
   '';
 
   meta = {
