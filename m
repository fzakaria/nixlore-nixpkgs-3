From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-face-tracker: fix build on darwin
Date: Fri, 25 Dec 2026 23:33:58 +0000
Message-ID: <607441.patch.a5d67dcc2503@nixpkgs.nixlore.dev>
In-Reply-To: <607441@nixpkgs.nixlore.dev>
References: <607441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607441/commits/a5d67dcc2503c7e1ef52862ffeb9c0d0b70acf6a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../plugins/obs-face-tracker/package.nix                      | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/package.nix
index 8c847a528ff9..917ad53661ef 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-face-tracker/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # The dock uses Qt private headers, which need an explicit find_package since Qt 6.10
     substituteInPlace CMakeLists.txt \
-      --replace-fail 'COMPONENTS Widgets Core Gui)' 'COMPONENTS Widgets Core Gui COMPONENTS_LINUX GuiPrivate)'
+      --replace-fail 'COMPONENTS Widgets Core Gui)' 'COMPONENTS Widgets Core Gui GuiPrivate)'
 
     # Mirrors upstream's ci/download-dlib-models.sh; CMake installs everything in data/
   ''
@@ -81,6 +81,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_DLIB_SUBMODULE" false)
     # Defaults to ON, which installs to a portable obs-plugins/64bit layout
     (lib.cmakeBool "LINUX_PORTABLE" false)
+    # Install a .plugin bundle on darwin, the only layout wrapOBS takes there
+    (lib.cmakeFeature "MACOSX_PLUGIN_BUNDLE_TYPE" "BNDL")
   ];
 
   passthru = {
