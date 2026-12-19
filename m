From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] coolercontrold: add kmod and stress-ng to PATH
Date: Sat, 19 Dec 2026 17:14:18 +0000
Message-ID: <604733.patch.de741de23a28@nixpkgs.nixlore.dev>
In-Reply-To: <604733@nixpkgs.nixlore.dev>
References: <604733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604733/commits/de741de23a28f5c36963153eb2587312f2fd2006
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/co/coolercontrold/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/coolercontrold/package.nix b/pkgs/by-name/co/coolercontrold/package.nix
index 474c8b2f74ac..44b1565e4c12 100644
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
 
