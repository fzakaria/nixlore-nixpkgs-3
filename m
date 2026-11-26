From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] interstellar: make extraWrapProgramArgs a list
Date: Thu, 26 Nov 2026 14:41:31 +0000
Message-ID: <593662.patch.93c4c985a989@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/93c4c985a9899f3e04387c4aaec14fb89d57da62
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144131.Mz5xsijlnETp6qmeSN2juHCsjg6aI1Gv1IeA4tDdWZ8@z>

---
 pkgs/by-name/in/interstellar/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/in/interstellar/package.nix b/pkgs/by-name/in/interstellar/package.nix
index d1ceeada317a..cef4270b6785 100644
--- a/pkgs/by-name/in/interstellar/package.nix
+++ b/pkgs/by-name/in/interstellar/package.nix
@@ -71,9 +71,12 @@ flutter341.buildFlutterApplication (finalAttrs: {
     install -D --mode=0644 linux/appimage/interstellar.desktop --target-directory $out/share/applications
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/${finalAttrs.pname}/lib
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/${finalAttrs.pname}/lib"
+  ];
 
   passthru = {
     pubspecSource =
