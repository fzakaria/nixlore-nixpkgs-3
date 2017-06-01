From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] resilio-sync: cosmetic changes
Date: Thu, 01 Jun 2017 18:00:09 +0000
Message-ID: <26303.patch.e95927f1affb@nixpkgs.nixlore.dev>
In-Reply-To: <26303@nixpkgs.nixlore.dev>
References: <26303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26303/commits/e95927f1affbf942b3727a0f971ee605caf94967
X-GitHub-Login: cynic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/resilio-sync/default.nix       | 28 +++++++++----------
 1 file changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/resilio-sync/default.nix b/pkgs/applications/networking/resilio-sync/default.nix
index 706bc7841ca6..7622cb76ad2a 100644
--- a/pkgs/applications/networking/resilio-sync/default.nix
+++ b/pkgs/applications/networking/resilio-sync/default.nix
@@ -5,22 +5,18 @@ let
     "x86_64-linux" = "x64";
     "i686-linux" = "i386";
   }.${stdenv.system};
-  sha256s = {
-    "x86_64-linux" = "15gji5zqs1py92bpwvvq0r1spl0yynbrsnh4ajphwq17bqys3192";
-    "i686-linux"   = "1y67bd63b95va7g2676rgp2clvcy09pnmivy00r2w46y7kwwwbj8";
-  };
   libPath = stdenv.lib.makeLibraryPath [ stdenv.cc.libc ];
-in
 
-stdenv.mkDerivation rec {
+in stdenv.mkDerivation rec {
   name = "resilio-sync-${version}";
   version = "2.5.2";
 
   src = fetchurl {
-    urls = [
-      "https://download-cdn.resilio.com/${version}/linux-${arch}/resilio-sync_${arch}.tar.gz"
-    ];
-    sha256 = sha256s.${stdenv.system};
+    url = "https://download-cdn.resilio.com/${version}/linux-${arch}/resilio-sync_${arch}.tar.gz";
+    sha256 = {
+      "x86_64-linux" = "15gji5zqs1py92bpwvvq0r1spl0yynbrsnh4ajphwq17bqys3192";
+      "i686-linux"   = "1y67bd63b95va7g2676rgp2clvcy09pnmivy00r2w46y7kwwwbj8";
+    }.${stdenv.system};
   };
 
   dontStrip = true; # Don't strip, otherwise patching the rpaths breaks
@@ -28,14 +24,16 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     install -D rslsync "$out/bin/rslsync"
-    patchelf --interpreter "$(< $NIX_CC/nix-support/dynamic-linker)" --set-rpath ${libPath} "$out/bin/rslsync"
+    patchelf \
+      --interpreter "$(< $NIX_CC/nix-support/dynamic-linker)" \
+      --set-rpath ${libPath} "$out/bin/rslsync"
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "Automatically sync files via secure, distributed technology";
     homepage    = https://www.resilio.com/;
-    license     = stdenv.lib.licenses.unfreeRedistributable;
-    platforms   = stdenv.lib.platforms.linux;
-    maintainers = with stdenv.lib.maintainers; [ domenkozar thoughtpolice cwoac ];
+    license     = licenses.unfreeRedistributable;
+    platforms   = platforms.linux;
+    maintainers = with maintainers; [ domenkozar thoughtpolice cwoac ];
   };
 }
