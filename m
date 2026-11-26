From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] simple-live-app: make extraWrapProgramArgs a list
Date: Thu, 26 Nov 2026 14:41:40 +0000
Message-ID: <593662.patch.1f29215328b0@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/1f29215328b0ff635df3449ad9a08905d1e667ea
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144140.6A4CEBFfODZl0srOQJl8r6zjjki9f74_LrQK4KRvA2U@z>

---
 pkgs/by-name/si/simple-live-app/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/simple-live-app/package.nix b/pkgs/by-name/si/simple-live-app/package.nix
index 1f1b4f0e81d3..5898181e7fdc 100644
--- a/pkgs/by-name/si/simple-live-app/package.nix
+++ b/pkgs/by-name/si/simple-live-app/package.nix
@@ -47,9 +47,12 @@ flutter332.buildFlutterApplication rec {
     install -Dm644 assets/logo.png $out/share/icons/simple-live-app.png
   '';
 
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/simple-live-app/lib
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/simple-live-app/lib"
+  ];
 
   passthru.updateScript = ./update.sh;
 
