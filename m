From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] coolercontrold: add kmod and stress-ng to PATH
Date: Sat, 21 Nov 2026 12:32:40 +0000
Message-ID: <591265.patch.ff0f87d3a4a7@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/ff0f87d3a4a7dcb2baf7ab20bc356da2f4ef1fd6
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121123240.nLytxqBvXrnlIDiMs4OrvutMZNW5HSq5SWNrjy8IGpg@z>

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/coolercontrold/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coolercontrold/package.nix b/pkgs/by-name/co/coolercontrold/package.nix
index b9573eff12fa..88ea970a66ca 100644
--- a/pkgs/by-name/co/coolercontrold/package.nix
+++ b/pkgs/by-name/co/coolercontrold/package.nix
@@ -5,6 +5,7 @@
   callPackage,
   hwdata,
   installShellFiles,
+  kmod,
   libdrm,
   libglvnd,
   liquidctl,
@@ -12,6 +13,7 @@
   pkg-config,
   python3Packages,
   rustPlatform,
+  stress-ng,
   versionCheckHook,
   vulkan-loader,
   which,
@@ -68,7 +70,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     buildPythonPath "''${pythonPath[*]}"
     wrapProgram $out/bin/coolercontrold \
-      --prefix PATH : "${lib.makeBinPath [ which ]}:$program_PATH" \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          kmod
+          stress-ng
+          which
+        ]
+      }:$program_PATH" \
       --prefix PYTHONPATH : "$program_PYTHONPATH"
   '';
 
