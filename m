From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] obs-studio: stop inheriting the ubuntu CMake preset
Date: Fri, 25 Dec 2026 11:31:04 +0000
Message-ID: <607192.patch.9795ad76d152@nixpkgs.nixlore.dev>
In-Reply-To: <607192@nixpkgs.nixlore.dev>
References: <607192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607192/commits/9795ad76d152b8f99249302edbc7fc572d9830c0
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ob/obs-studio/CMakeUserPresets.json | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ob/obs-studio/CMakeUserPresets.json b/pkgs/by-name/ob/obs-studio/CMakeUserPresets.json
index c6ee6bd89828..94825b8a1a95 100644
--- a/pkgs/by-name/ob/obs-studio/CMakeUserPresets.json
+++ b/pkgs/by-name/ob/obs-studio/CMakeUserPresets.json
@@ -4,7 +4,8 @@
     {
       "name": "nixpkgs-linux",
       "displayName": "Nixpkgs (Linux)",
-      "inherits": ["ubuntu"],
+      "inherits": ["environmentVars"],
+      "generator": "Ninja",
       "binaryDir": "${sourceDir}/build"
     },
     {
