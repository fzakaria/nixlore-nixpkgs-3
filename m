From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] renode-dts2repl: 0-unstable-2026-12-10 -> 0-unstable-2026-12-22
Date: Thu, 24 Dec 2026 21:19:13 +0000
Message-ID: <607046.patch.8eb2186df88e@nixpkgs.nixlore.dev>
In-Reply-To: <607046@nixpkgs.nixlore.dev>
References: <607046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607046/commits/8eb2186df88eea4c276bde67e5649e717f4b2664
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update adds the Renode STM32C5_RCC model for STM32C5 RCC, Andes
XIP flash overlays, overlay stubs for MKE17Z9, MCXW236 and STM32N6, and
support for the infineon,scb-uart compatible. It also fixes a CracenCore
regression on nRF54L15 and nRF54LM20A and sets the default number of MPU
regions for Cortex-R8 cores.

Changes: https://github.com/antmicro/dts2repl/compare/65c610379a9c...efa56e23a1d0

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit f21747d169adbd4066d6c8ddef9ac576ece42678)
---
 pkgs/by-name/re/renode-dts2repl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-dts2repl/package.nix b/pkgs/by-name/re/renode-dts2repl/package.nix
index c4e8eb8277fc..d39faec368ab 100644
--- a/pkgs/by-name/re/renode-dts2repl/package.nix
+++ b/pkgs/by-name/re/renode-dts2repl/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "renode-dts2repl";
-  version = "0-unstable-2026-12-10";
+  version = "0-unstable-2026-12-22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "antmicro";
     repo = "dts2repl";
-    rev = "65c610379a9c3b5dfdf11c1736da955299b4d907";
-    hash = "sha256-kS3iET3uFLyrXekO1L5M1RCiFRdfW6cNoq8gu7dgz54=";
+    rev = "efa56e23a1d09e6c892666f7500dbbe94b90b4ec";
+    hash = "sha256-HyECVpwGv1u6tinUNCOz4lOiTMsFyFaptWDLsVyxHZw=";
   };
 
   nativeBuildInputs = [
