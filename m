From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio: add extraPythonPackages to wrapOBS
Date: Fri, 25 Dec 2026 11:32:28 +0000
Message-ID: <607194.patch.d10fc2d12401@nixpkgs.nixlore.dev>
In-Reply-To: <607194@nixpkgs.nixlore.dev>
References: <607194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607194/commits/d10fc2d12401e3e75702c7a8b7c825da5a13b91f
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ob/obs-studio/package.nix | 2 +-
 pkgs/by-name/ob/obs-studio/wrapper.nix | 8 ++++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obs-studio/package.nix b/pkgs/by-name/ob/obs-studio/package.nix
index 2731e7b00af9..7c6ee69689a7 100644
--- a/pkgs/by-name/ob/obs-studio/package.nix
+++ b/pkgs/by-name/ob/obs-studio/package.nix
@@ -334,7 +334,7 @@ stdenv.mkDerivation (finalAttrs: {
   );
 
   passthru = {
-    inherit cef;
+    inherit cef python3;
     updateScript = ./update.sh;
 
     # obs-studio-plugins, built against this OBS
diff --git a/pkgs/by-name/ob/obs-studio/wrapper.nix b/pkgs/by-name/ob/obs-studio/wrapper.nix
index 5f3a5fbf9859..40981dab5adf 100644
--- a/pkgs/by-name/ob/obs-studio/wrapper.nix
+++ b/pkgs/by-name/ob/obs-studio/wrapper.nix
@@ -9,12 +9,17 @@
 
 {
   plugins ? [ ],
+  extraPythonPackages ? (_: [ ]),
 }:
 
 let
   # Some plugins needs extra environment, see obs-gstreamer for an example.
   pluginArguments = lib.concatMap (plugin: plugin.obsWrapperArguments or [ ]) plugins;
+  pythonPackages = extraPythonPackages obs-studio.python3.pkgs;
 in
+assert lib.assertMsg (
+  stdenv.hostPlatform.isDarwin -> pythonPackages == [ ]
+) "wrapOBS: extraPythonPackages is only supported on Linux, where OBS embeds its own Python";
 if stdenv.hostPlatform.isDarwin then
   # OBS.app, which starts OBS with the plugins' bundles
   # (lib/obs-plugins/*.plugin) in OBS_PLUGINS_PATH. OBS loads its own modules
@@ -89,6 +94,9 @@ else
           ''--set OBS_LEGACY_PLUGINS_PATH "${pluginsJoined}/lib/obs-plugins"''
           ''--set OBS_LEGACY_PLUGINS_DATA_PATH "${pluginsJoined}/share/obs/obs-plugins"''
         ]
+        ++ lib.optional (
+          pythonPackages != [ ]
+        ) ''--prefix PYTHONPATH : "${obs-studio.python3.pkgs.makePythonPath pythonPackages}"''
         ++ lib.unique pluginArguments;
       in
       # Plugins in the new layout install lib/obs-modules/plugins/<plugin>.so
