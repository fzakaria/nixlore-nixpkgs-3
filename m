From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] lidarr: fix connections to Jellyfin 12+
Date: Fri, 01 Jan 2027 09:53:34 +0000
Message-ID: <610097.patch.3f7802b1964a@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/3f7802b1964a732b2c02a7d6d2d72f183e8fa171
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jellyfin 12 dropped the /mediabrowser prefix and the
X-MediaBrowser-Token header.

(cherry picked from commit 394b1bf7d70de41cc7976b5716671f2640b02039)
---
 pkgs/by-name/li/lidarr/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
index 31c09e739fe3..742ef818452e 100644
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
