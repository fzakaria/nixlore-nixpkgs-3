From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aribb24: build debug info
Date: Sat, 19 Dec 2026 11:19:22 +0000
Message-ID: <604612.patch.fabb612bfdb0@nixpkgs.nixlore.dev>
In-Reply-To: <604612@nixpkgs.nixlore.dev>
References: <604612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604612/commits/fabb612bfdb0f540eebb13bc3e5837ff65b66c04
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aribb24/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ar/aribb24/package.nix b/pkgs/by-name/ar/aribb24/package.nix
index 88b1e7795f10..ff77ebe68950 100644
--- a/pkgs/by-name/ar/aribb24/package.nix
+++ b/pkgs/by-name/ar/aribb24/package.nix
@@ -36,6 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  separateDebugInfo = true;
+
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
