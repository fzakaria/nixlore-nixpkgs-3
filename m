From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/30] seadrive-gui: remove unnecessary Release cmake flag
Date: Mon, 12 Aug 2019 20:14:42 +0000
Message-ID: <66540.patch.181fa717a4e1@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/181fa717a4e101c7d3c4b4c29197345aca6ac963
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs cmake adds the "-DCMAKE_BUILD_TYPE=Release" flag by default.
---
 pkgs/applications/networking/seadrive-gui/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/applications/networking/seadrive-gui/default.nix b/pkgs/applications/networking/seadrive-gui/default.nix
index 6d340b56dee6..e8239cfaa066 100644
--- a/pkgs/applications/networking/seadrive-gui/default.nix
+++ b/pkgs/applications/networking/seadrive-gui/default.nix
@@ -42,10 +42,6 @@ stdenv.mkDerivation rec {
     qtwebengine
   ];
 
-  # seadrive-gui defaults to Debug build type
-  # https://github.com/haiwen/seadrive-gui/blob/v1.0.7/CMakeLists.txt#L13
-  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" ];
-
   # seadrive-gui calls seadrive-daemon/bin/seadrive at runtime
   # seadrive-daemon implements the actual file syncing,
   # while seadrive-gui is a gui to call and monitor seadrive-daemon
