From: "Oliver Deja" <oliver.deja@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.semgrep: unset PYTHONPATH in wrapper
Date: Thu, 31 Dec 2026 15:50:54 +0000
Message-ID: <609874.patch.df015806d936@nixpkgs.nixlore.dev>
In-Reply-To: <609874@nixpkgs.nixlore.dev>
References: <609874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609874/commits/df015806d936a363da0b1bc1fa971d52b1c30cbb
X-GitHub-Login: dtki7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unset PYTHONPATH because this can break things and we only
need our explicitly set dependencies
---
 pkgs/development/python-modules/semgrep/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/semgrep/default.nix b/pkgs/development/python-modules/semgrep/default.nix
index baca4fbe50fb..2fe9220d1699 100644
--- a/pkgs/development/python-modules/semgrep/default.nix
+++ b/pkgs/development/python-modules/semgrep/default.nix
@@ -112,6 +112,13 @@ buildPythonPackage (finalAttrs: {
   # copies the binary but doesn't retain the executable bit
   env.SEMGREP_SKIP_BIN = true;
 
+  # unset PYTHONPATH because this can break things and we only
+  # need our explicitly set dependencies
+  makeWrapperArgs = [
+    "--unset"
+    "PYTHONPATH"
+  ];
+
   pythonRelaxDeps = [
     "boltons"
     "click"
