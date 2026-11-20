From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.litedram: backport the DDR3/DDR4 rtt_nom fix
Date: Fri, 20 Nov 2026 02:45:36 +0000
Message-ID: <590718.patch.cbc7a78df034@nixpkgs.nixlore.dev>
In-Reply-To: <590718@nixpkgs.nixlore.dev>
References: <590718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590718/commits/cbc7a78df034d035387a3da304e33681d3d2d76d
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2026.08 stored a configured rtt_nom where the init sequence does not read
it, so DDR3 and DDR4 cores kept 60 ohm nominal termination.

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_015ELuVQnxYfvRGHKgZVYXSZ
---
 pkgs/development/python-modules/litedram/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/litedram/default.nix b/pkgs/development/python-modules/litedram/default.nix
index e49dfc610d90..68a6f744fb56 100644
--- a/pkgs/development/python-modules/litedram/default.nix
+++ b/pkgs/development/python-modules/litedram/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   litex,
   pyyaml,
@@ -20,6 +21,14 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-AsySWooAyTV1L6ottZqOXklq6hp6MO8ZQ5Cg/rPi3t0=";
   };
 
+  patches = [
+    # A DDR3/DDR4 rtt_nom setting was stored where the init sequence does not read it.
+    (fetchpatch {
+      url = "https://github.com/enjoy-digital/litedram/commit/e7c7fc5ea61422b83ed236e12450417d97a1b69f.patch";
+      hash = "sha256-8PJAEBvnVmQx4ID8iu5ERTMAvBIRdfKKwaSA7h1Vl/E=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
