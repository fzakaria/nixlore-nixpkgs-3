From: "Joerg Thalheim" <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kitty: nitpicks
Date: Sun, 22 Oct 2017 12:53:16 +0000
Message-ID: <30687.patch.179feff8641e@nixpkgs.nixlore.dev>
In-Reply-To: <30687@nixpkgs.nixlore.dev>
References: <30687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30687/commits/179feff8641e16f234666b3cd001b6407cb0ed0b
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/kitty/default.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
index a029de530f0b..adb90102cba3 100644
--- a/pkgs/applications/misc/kitty/default.nix
+++ b/pkgs/applications/misc/kitty/default.nix
@@ -13,22 +13,20 @@ buildPythonApplication rec {
     sha256 = "1gvr9l3bgbf87b2ih36zfi5qcga925vjjr8snbak7sgxqzifimij";
   };
 
-  buildInputs = [ pkgconfig glew fontconfig glfw ncurses libunistring ];
+  buildInputs = [ glew fontconfig glfw ncurses libunistring ];
+
+  nativeBuildInputs = [ pkgconfig ];
 
   buildPhase = ''
     python3 setup.py linux-package
   '';
 
   installPhase = ''
-    cd linux-package
-    mkdir -p $out/bin/
-    mkdir -p $out/lib/
-    mkdir -p $out/share
-    cp -r bin/* $out/bin
-    cp -r share/* $out/share/
-    cp -r lib/* $out/lib/
-
-    wrapProgram "$out/bin/kitty" --set PATH "$out/bin:/run/wrappers/bin:/run/current-system/sw/bin:${stdenv.lib.makeBinPath [ imagemagick ]}"
+    runHook preInstall
+    mkdir -p $out
+    cp -r linux-package/{bin,share,lib} $out
+    wrapProgram "$out/bin/kitty" --prefix PATH : "$out/bin:${stdenv.lib.makeBinPath [ imagemagick ]}"
+    runHook postInstall
   '';
 
   meta = with stdenv.lib; {
