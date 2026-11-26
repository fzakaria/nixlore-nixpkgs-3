From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] yubioath-flutter: make extraWrapProgramArgs a list
Date: Thu, 26 Nov 2026 14:41:41 +0000
Message-ID: <593662.patch.39407eb4cbd3@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/39407eb4cbd3e28379769d99968eccc6d2893a82
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144141.csXfejYTRtspvHkqnUndLZzvo5rWvb9heRHLLxFkIJ0@z>

---
 pkgs/by-name/yu/yubioath-flutter/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yu/yubioath-flutter/package.nix b/pkgs/by-name/yu/yubioath-flutter/package.nix
index 9949d2530d9e..b9b40358eab4 100644
--- a/pkgs/by-name/yu/yubioath-flutter/package.nix
+++ b/pkgs/by-name/yu/yubioath-flutter/package.nix
@@ -74,9 +74,12 @@ flutter347.buildFlutterApplication rec {
   '';
 
   # Needed for QR scanning to work
-  extraWrapProgramArgs = ''
-    --prefix PATH : ${lib.makeBinPath [ gnome-screenshot ]}
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ gnome-screenshot ])
+  ];
 
   passthru = {
     helper = python3Packages.callPackage ./helper.nix { inherit src version meta; };
