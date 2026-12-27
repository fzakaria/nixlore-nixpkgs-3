From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-monitor: enable checks
Date: Sun, 27 Dec 2026 19:47:12 +0000
Message-ID: <608190.patch.18dab494f59d@nixpkgs.nixlore.dev>
In-Reply-To: <608190@nixpkgs.nixlore.dev>
References: <608190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608190/commits/18dab494f59d847e6f2fd9ef496e4f0b02158d73
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests run offline with a writable home directory.

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/by-name/cl/claude-monitor/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/claude-monitor/package.nix b/pkgs/by-name/cl/claude-monitor/package.nix
index 6599409462a1..c5c2277ac40b 100644
--- a/pkgs/by-name/cl/claude-monitor/package.nix
+++ b/pkgs/by-name/cl/claude-monitor/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   python3Packages,
+  writableTmpDirAsHomeHook,
   fetchFromGitHub,
 }:
 
@@ -28,8 +29,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
     wcwidth
   ];
 
-  # Tests require Claude API access and local data files
-  doCheck = false;
+  nativeCheckInputs = [
+    writableTmpDirAsHomeHook
+    python3Packages.pytestCheckHook
+    python3Packages.pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [ "claude_monitor" ];
 
   meta = {
     description = "Real-time Claude Code usage monitor";
