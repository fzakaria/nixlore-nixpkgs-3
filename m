From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-ptz: fix build on darwin
Date: Fri, 25 Dec 2026 23:06:58 +0000
Message-ID: <607434.patch.f6178f413d35@nixpkgs.nixlore.dev>
In-Reply-To: <607434@nixpkgs.nixlore.dev>
References: <607434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607434/commits/f6178f413d35d343bc0ef45cd355aa25aa0389cc
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix       | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix
index 60d68792ff83..9476614e256b 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-ptz/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail 'COMMAND git describe --tags --dirty' 'COMMAND echo ${finalAttrs.version}'
+    # Qt deprecated Q_OS_MAC: https://github.com/glikely/obs-ptz/pull/473
+    substituteInPlace shared/qjoysticks/QJoysticks/SDL_Joysticks.cpp \
+      --replace-fail 'defined Q_OS_MAC' 'defined Q_OS_MACOS'
   '';
 
   nativeBuildInputs = [ cmake ];
