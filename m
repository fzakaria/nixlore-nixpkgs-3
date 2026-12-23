From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codexbar: 0.87.0 -> 0.88.2
Date: Wed, 23 Dec 2026 22:35:26 +0000
Message-ID: <606676.patch.56d01017f5cd@nixpkgs.nixlore.dev>
In-Reply-To: <606676@nixpkgs.nixlore.dev>
References: <606676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606676/commits/56d01017f5cdba9c723a4eb80a4a382de2fcfd9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codexbar/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/codexbar/package.nix b/pkgs/by-name/co/codexbar/package.nix
index 0c851b401a85..0357271505d9 100644
--- a/pkgs/by-name/co/codexbar/package.nix
+++ b/pkgs/by-name/co/codexbar/package.nix
@@ -19,7 +19,7 @@
 
 let
   pname = "codexbar";
-  version = "0.87.0";
+  version = "0.88.2";
 
   passthru.updateScript = writeShellScript "update-codexbar" ''
     set -euo pipefail
@@ -55,7 +55,7 @@ if stdenvNoCC.hostPlatform.isDarwin then
 
     src = fetchurl {
       url = "https://github.com/steipete/CodexBar/releases/download/v${finalAttrs.version}/CodexBar-macos-universal-${finalAttrs.version}.zip";
-      hash = "sha256-HwvRCZEudCYbaDDaCNoPj2Ff7XdCoZpqyJpFUsgVNXI=";
+      hash = "sha256-Yiso4JUfVFon5fP0WGzFoVObXjEpcK0Q8SQ6lz9CjMY=";
     };
 
     sourceRoot = ".";
@@ -89,12 +89,12 @@ else
       owner = "steipete";
       repo = "CodexBar";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-6xBlnPBYtHJKsecaFbXlrqptcIMbdF7OvW3XY5Ucq6A=";
+      hash = "sha256-Wr+LWP7fWFV++Afu1EBSUpplrK3/K+Er8aW4sB3g+wM=";
     };
 
     swiftpmDeps = fetchSwiftPMDeps {
       inherit (finalAttrs) pname version src;
-      hash = "sha256-Io+mFrxb38RtPEKMxpi3a8lYFpoHnQ7dMh6xbUO5jAE=";
+      hash = "sha256-3PAjCztCUVYDIYJoe6Jl4OF/f2tB7qjqvR5hCwZ03xQ=";
     };
 
     postPatch = ''
