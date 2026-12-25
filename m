From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/37] obs-studio-plugins.obs-advanced-masks: fix build on darwin
Date: Fri, 25 Dec 2026 15:54:35 +0000
Message-ID: <607269.patch.c8102afa1f44@nixpkgs.nixlore.dev>
In-Reply-To: <607269@nixpkgs.nixlore.dev>
References: <607269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607269/commits/c8102afa1f443ed5ce7efc319ff22a5fb4f52dc4
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../plugins/obs-advanced-masks/package.nix                     | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-advanced-masks/package.nix b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-advanced-masks/package.nix
index 3eeef0c7d142..7c09b96e4e1e 100644
--- a/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-advanced-masks/package.nix
+++ b/pkgs/by-name/ob/obs-studio-plugin-set/plugins/obs-advanced-masks/package.nix
@@ -42,6 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
   ];
 
+  # nlohmann_json uses char_traits<unsigned char>, which is deprecated in libc++
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
   dontWrapQtApps = true;
 
   passthru.updateScript = nix-update-script { };
