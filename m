From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] localsend: make extraWrapProgramArgs a list
Date: Thu, 26 Nov 2026 14:41:34 +0000
Message-ID: <593662.patch.15a4655048f0@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/15a4655048f0203fa4a0c94b44cc38f289e3284b
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144134.U0Y5M9UFprd0MehcGNYEuL_qZqo4iEcUXsaP2kYBTyg@z>

---
 pkgs/by-name/lo/localsend/linux.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/localsend/linux.nix b/pkgs/by-name/lo/localsend/linux.nix
index bcd14e8756f3..5af1a024f2ed 100644
--- a/pkgs/by-name/lo/localsend/linux.nix
+++ b/pkgs/by-name/lo/localsend/linux.nix
@@ -88,9 +88,12 @@ flutter341.buildFlutterApplication (finalAttrs: {
     done
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/localsend/lib
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/localsend/lib"
+  ];
 
   desktopItems = [
     (makeDesktopItem {
