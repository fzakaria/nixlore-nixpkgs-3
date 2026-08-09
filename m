From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/19] qt6.qtmultimedia: drop unused ENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS flag
Date: Sun, 09 Aug 2026 12:12:12 +0000
Message-ID: <550761.patch.463d8b5898e8@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/463d8b5898e8eff9c0834a994c845b77b80cc5aa
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121212.7VwQBzznqxTHQB1FaXx2IkIKIf0gdCvR2CT3VEjC_Gs@z>

CMake lists this one under "Manually-specified variables were not used by
the project".
`ENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS` does not occur anywhere in the
qtmultimedia 6.12.1 sources.
The FFmpeg plugin picks up the VAAPI soversion through
`qt_internal_multimedia_find_vaapi_soversion()` instead.

Assisted-by: Claude Code (Opus 5)
---
 pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index d436e5ad8a96..d8fe9773dc60 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -64,7 +64,6 @@ qtModule {
   ];
 
   cmakeFlags = [
-    "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0"
     # don't dlopen pipewire
     "-DFEATURE_pipewire_symbolloader=0"
     "-DQt6ShaderToolsTools_DIR=${pkgsBuildBuild.qt6.qtshadertools}/lib/cmake/Qt6ShaderToolsTools"
