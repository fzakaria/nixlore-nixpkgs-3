From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aribb24: split output
Date: Sat, 19 Dec 2026 11:19:21 +0000
Message-ID: <604612.patch.0f1b4654773d@nixpkgs.nixlore.dev>
In-Reply-To: <604612@nixpkgs.nixlore.dev>
References: <604612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604612/commits/0f1b4654773def2fb23f218e5412a12a5573164b
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/aribb24/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ar/aribb24/package.nix b/pkgs/by-name/ar/aribb24/package.nix
index f1cf59a5cf20..88b1e7795f10 100644
--- a/pkgs/by-name/ar/aribb24/package.nix
+++ b/pkgs/by-name/ar/aribb24/package.nix
@@ -30,6 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
     tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
