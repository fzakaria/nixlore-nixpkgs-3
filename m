From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireshark: export QT_PLUGIN_PATH in shellHook
Date: Mon, 02 Jul 2018 09:39:07 +0000
Message-ID: <42864.patch.36aabb2bda4c@nixpkgs.nixlore.dev>
In-Reply-To: <42864@nixpkgs.nixlore.dev>
References: <42864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42864/commits/36aabb2bda4ca144718c5304f718626dd153e59c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...else program fails with:
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".
---
 pkgs/applications/networking/sniffers/wireshark/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
index ef1dade4dddd..4fb0afd56fdc 100644
--- a/pkgs/applications/networking/sniffers/wireshark/default.nix
+++ b/pkgs/applications/networking/sniffers/wireshark/default.nix
@@ -91,6 +91,7 @@ in stdenv.mkDerivation {
   shellHook = ''
     # to be able to run the resulting binary
     export WIRESHARK_RUN_FROM_BUILD_DIRECTORY=1
+    export QT_PLUGIN_PATH=${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}
   '';
 
   meta = with stdenv.lib; {
