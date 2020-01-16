From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! signal-desktop: use autoPatchelfHook, wrap properly
Date: Thu, 16 Jan 2020 22:56:25 +0000
Message-ID: <77850.patch.78dbfe34956a@nixpkgs.nixlore.dev>
In-Reply-To: <77850@nixpkgs.nixlore.dev>
References: <77850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77850/commits/78dbfe34956a94b06709af7e8e9784f14c05cdf2
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/signal-desktop/default.nix  | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
index 2012dd9b5d59..bc41b0236274 100644
--- a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
+++ b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
@@ -87,6 +87,7 @@ in stdenv.mkDerivation rec {
 
   dontBuild = true;
   dontConfigure = true;
+  dontPatchELF = true;
 
   installPhase = ''
     mkdir -p $out/lib
@@ -94,21 +95,22 @@ in stdenv.mkDerivation rec {
     mv usr/share $out/share
     mv opt/Signal $out/lib
 
-    chmod -R g-w $out
-
     # Symlink to bin
     mkdir -p $out/bin
     ln -s $out/lib/Signal/signal-desktop $out/bin/signal-desktop
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : "${stdenv.lib.makeLibraryPath [ stdenv.cc.cc ] }"
+      ${customLanguageWrapperArgs}
+    )
 
     # Fix the desktop link
     substituteInPlace $out/share/applications/signal-desktop.desktop \
       --replace /opt/Signal/signal-desktop $out/bin/signal-desktop
   '';
 
-  preFixup = ''
-    gappsWrapperArgs+=(${customLanguageWrapperArgs})
-  '';
-
   meta = {
     description = "Private, simple, and secure messenger";
     longDescription = ''
