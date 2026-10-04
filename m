From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/88] mcuboot-imgtool: fix pname to match dist metadata
Date: Sun, 04 Oct 2026 18:44:21 +0000
Message-ID: <570239.patch.3bc2a0b14ed7@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/3bc2a0b14ed74859d5167b8b63b45318ac50e3d3
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/mc/mcuboot-imgtool/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcuboot-imgtool/package.nix b/pkgs/by-name/mc/mcuboot-imgtool/package.nix
index e67b462fee22..601cee4ac683 100644
--- a/pkgs/by-name/mc/mcuboot-imgtool/package.nix
+++ b/pkgs/by-name/mc/mcuboot-imgtool/package.nix
@@ -6,13 +6,12 @@
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "mcuboot-imgtool";
+  pname = "imgtool";
   version = "2.5.2";
   pyproject = true;
 
   src = fetchPypi {
-    inherit (finalAttrs) version;
-    pname = "imgtool";
+    inherit (finalAttrs) pname version;
     hash = "sha256-iHyGn5wkN2xjp8PGT1U8PQ+2n7pWhCdPwm2H5ANj7HQ=";
   };
 
