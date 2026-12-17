From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renode-dts2repl: 0-unstable-2026-12-10 -> 0-unstable-2026-12-15
Date: Thu, 17 Dec 2026 09:03:40 +0000
Message-ID: <603594.patch.461a5aeaeb02@nixpkgs.nixlore.dev>
In-Reply-To: <603594@nixpkgs.nixlore.dev>
References: <603594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603594/commits/461a5aeaeb02d75bb7814476498132892c00ea9c
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update adds overlay stubs for NXP MKE17Z9 (OSC32_CR) and MCXW236
(secure ANACTRL, non-secure syscon mirror) and for STM32N6 RCC
initialization. It also sets the default number of MPU regions for
Cortex-R8 cores.

Changes: https://github.com/antmicro/dts2repl/compare/65c610379a9c...4f4f86871a8f

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/renode-dts2repl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renode-dts2repl/package.nix b/pkgs/by-name/re/renode-dts2repl/package.nix
index 85b51bf71394..8dca62dd2177 100644
--- a/pkgs/by-name/re/renode-dts2repl/package.nix
+++ b/pkgs/by-name/re/renode-dts2repl/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "renode-dts2repl";
-  version = "0-unstable-2026-12-10";
+  version = "0-unstable-2026-12-15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "antmicro";
     repo = "dts2repl";
-    rev = "65c610379a9c3b5dfdf11c1736da955299b4d907";
-    hash = "sha256-kS3iET3uFLyrXekO1L5M1RCiFRdfW6cNoq8gu7dgz54=";
+    rev = "4f4f86871a8f222179f5c79b7a728cc6520bc804";
+    hash = "sha256-2U0GGYnGf1aSOGkxw5CS1ki9X3KP5qfuxzLakpuQf/0=";
   };
 
   nativeBuildInputs = [
