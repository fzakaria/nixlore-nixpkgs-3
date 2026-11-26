From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] piliplus: make extraWrapProgramArgs a list
Date: Thu, 26 Nov 2026 14:41:36 +0000
Message-ID: <593662.patch.a6c50d3c93d0@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/a6c50d3c93d0407224255e8c42baa0bd17d5b719
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144136.gTlIDOkaeFeTxl7b4tgSnsIkV5yQ2QbrNo2xjNDOwcI@z>

---
 pkgs/by-name/pi/piliplus/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
index 3c40dea48cbf..dbd55ca788dc 100644
--- a/pkgs/by-name/pi/piliplus/package.nix
+++ b/pkgs/by-name/pi/piliplus/package.nix
@@ -119,7 +119,12 @@ flutter.buildFlutterApplication {
 
   flutterBuildFlags = [ "--dart-define-from-file=pili_release.json" ];
 
-  extraWrapProgramArgs = "--prefix LD_LIBRARY_PATH : $out/app/piliplus/lib";
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/piliplus/lib"
+  ];
 
   postInstall = ''
     declare -A sizes=(
