From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-diff: pin nodejs_24
Date: Mon, 28 Dec 2026 16:20:56 +0000
Message-ID: <608554.patch.9b732e517be7@nixpkgs.nixlore.dev>
In-Reply-To: <608554@nixpkgs.nixlore.dev>
References: <608554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608554/commits/9b732e517be76624942b3e346650fbcd966b3a70
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/js/json-diff/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/js/json-diff/package.nix b/pkgs/by-name/js/json-diff/package.nix
index b7746e502721..a7699625584d 100644
--- a/pkgs/by-name/js/json-diff/package.nix
+++ b/pkgs/by-name/js/json-diff/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildNpmPackage,
+  nodejs_24,
   fetchFromGitHub,
   nix-update-script,
 }:
@@ -16,6 +17,8 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-b8CtttEmPUIuFba6yn0DhVsSM1RA8Jsl4+zGvk3EZ2s=";
   };
 
+  nodejs = nodejs_24;
+
   npmDepsHash = "sha256-hpnmBD9fyudjc3dzxZ5L5mhkCfRbw7BaAHKGf76qVDU=";
 
   npmBuildScript = "test";
