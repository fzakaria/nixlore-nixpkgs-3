From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lidarr: fix connections to Jellyfin 12+
Date: Mon, 14 Dec 2026 23:09:24 +0000
Message-ID: <602548.patch.394b1bf7d70d@nixpkgs.nixlore.dev>
In-Reply-To: <602548@nixpkgs.nixlore.dev>
References: <602548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602548/commits/394b1bf7d70de41cc7976b5716671f2640b02039
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jellyfin 12 dropped the /mediabrowser prefix and the
X-MediaBrowser-Token header.
---
 pkgs/by-name/li/lidarr/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
index 3c8aedb4aa6c..415dd5706dfe 100644
--- a/pkgs/by-name/li/lidarr/package.nix
+++ b/pkgs/by-name/li/lidarr/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  fetchpatch,
   buildDotnetModule,
   dotnetCorePackages,
   sqlite,
@@ -31,6 +32,22 @@ buildDotnetModule (finalAttrs: {
     hash = "sha256-vazxW5aYlUjXo2SNSyspc+hk1HoLHI0brbm7e/qSrk0=";
   };
 
+  patches = [
+    # Fix connections to Jellyfin 12+ (https://github.com/Lidarr/Lidarr/pull/6101).
+    (fetchpatch {
+      url = "https://github.com/Lidarr/Lidarr/commit/608e166d9f678e94a1d36443b9375adc90a9fa23.patch";
+      hash = "sha256-3EaTimNFKhqwPk+LofdSPq7B/aCmuU7l8s86aeZKHfU=";
+    })
+    (fetchpatch {
+      url = "https://github.com/Lidarr/Lidarr/commit/f03db6a885f3ef1bef4b1d5c4f1e6d2a1ec8d8b6.patch";
+      hash = "sha256-JIZk1NEBhHs0hWQTqFx+evOFyziW5mwMIGPfkzT2y5w=";
+    })
+    (fetchpatch {
+      url = "https://github.com/Lidarr/Lidarr/commit/77de65260250020be99e417b027752b1f1730c08.patch";
+      hash = "sha256-xa11hiJDbzRPhzeTQrLjz0xZ6Rz4gemyl0HLC7UDdv4=";
+    })
+  ];
+
   postPatch = ''
     mv src/NuGet.config NuGet.Config
     rm -r src/Runtimes
