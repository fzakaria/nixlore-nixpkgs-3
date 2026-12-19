From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/22] projectm-sdl-cpp: install desktop entry
Date: Sat, 19 Dec 2026 14:19:47 +0000
Message-ID: <604678.patch.c437620e39d8@nixpkgs.nixlore.dev>
In-Reply-To: <604678@nixpkgs.nixlore.dev>
References: <604678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604678/commits/c437620e39d8baaf85bdf4caf6631d1fa430b56e
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-fable-5-2
---
 pkgs/by-name/pr/projectm-sdl-cpp/package.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
index 54cfc3a09066..a252b3eef0de 100644
--- a/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
+++ b/pkgs/by-name/pr/projectm-sdl-cpp/package.nix
@@ -32,11 +32,6 @@ stdenv.mkDerivation {
       --replace-fail "SDL2::SDL2main" ""
   '';
 
-  cmakeFlags = [
-    # Doesn't seem to be present in the source tree, so the installation fails if enabled
-    (lib.cmakeBool "ENABLE_DESKTOP_ICON" false)
-  ];
-
   nativeBuildInputs = [
     cmake
   ];
