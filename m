From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.waveform: 1.8.1 -> 1.9.1
Date: Mon, 14 Dec 2026 05:58:22 +0000
Message-ID: <602196.patch.62fc6c45e06d@nixpkgs.nixlore.dev>
In-Reply-To: <602196@nixpkgs.nixlore.dev>
References: <602196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602196/commits/62fc6c45e06d4340688d18aaa710ed63b99ba213
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/waveform/package.nix     | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/waveform/package.nix b/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
index 70eaee598280..ac2322031078 100644
--- a/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/waveform/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "waveform";
-  version = "1.8.1";
+  version = "1.9.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -21,16 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "phandasm";
     repo = "waveform";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Bg1n1yV4JzNFEXFNayNa1exsSZhmRJ0RLHDjLWmqGZE=";
+    hash = "sha256-kSOny91aqR5smge3DjuzbR5zaHNwaaJNWg8DJkYv6K0=";
   };
 
-  postPatch = ''
-    substituteInPlace \
-      src/source.hpp src/source.cpp src/source_generic.cpp \
-      src/source_avx2.cpp src/source_avx.cpp \
-      --replace-fail circlebuf deque
-  '';
-
   nativeBuildInputs = [
     cmake
     pkg-config
