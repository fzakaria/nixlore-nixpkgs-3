From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whistle: 2.10.14 -> 2.10.16, adopt
Date: Wed, 23 Dec 2026 06:14:39 +0000
Message-ID: <606290.patch.f3b78c1345ee@nixpkgs.nixlore.dev>
In-Reply-To: <606290@nixpkgs.nixlore.dev>
References: <606290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606290/commits/f3b78c1345ee2e66fcca57684c8c58dadb17cd08
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whistle/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/wh/whistle/package.nix b/pkgs/by-name/wh/whistle/package.nix
index a7a03a06fa46..cd5fe9f3a0cf 100644
--- a/pkgs/by-name/wh/whistle/package.nix
+++ b/pkgs/by-name/wh/whistle/package.nix
@@ -4,27 +4,27 @@
   fetchFromGitHub,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "whistle";
-  version = "2.10.14";
+  version = "2.10.16";
 
   src = fetchFromGitHub {
     owner = "avwo";
     repo = "whistle";
-    rev = "v${version}";
-    hash = "sha256-B45QijfX9LWsaX7OlhumyHj/QBNpers/KQEYvR4SjZQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-t7t3D/31tAU+f7X29MzXh6oj0eG/XLuGUwQ7LT/vPpw=";
   };
 
-  npmDepsHash = "sha256-rNY3dyjcOTrHHAylHZDOnZCUbDSOsfM8uGV+jx5NEl4=";
+  npmDepsHash = "sha256-ajP9leQS6eVsuTpXLfzVMS1g0g6ifKrSl9BeirxmACU=";
 
   dontNpmBuild = true;
 
   meta = {
     description = "HTTP, HTTP2, HTTPS, Websocket debugging proxy";
     homepage = "https://github.com/avwo/whistle";
-    changelog = "https://github.com/avwo/whistle/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/avwo/whistle/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ VZstless ];
     mainProgram = "whistle";
   };
-}
+})
