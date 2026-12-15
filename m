From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amd-debug-tools: 0.2.22 -> 0.3.2
Date: Tue, 15 Dec 2026 17:56:42 +0000
Message-ID: <602884.patch.c48114ee2f99@nixpkgs.nixlore.dev>
In-Reply-To: <602884@nixpkgs.nixlore.dev>
References: <602884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602884/commits/c48114ee2f998300b634b8116947b6620c93082a
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://git.kernel.org/pub/scm/linux/kernel/git/superm1/amd-debug-tools.git/tag/?h=0.3.2
---
 pkgs/by-name/am/amd-debug-tools/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/am/amd-debug-tools/package.nix b/pkgs/by-name/am/amd-debug-tools/package.nix
index 22e524c75b05..b547c45e86f5 100644
--- a/pkgs/by-name/am/amd-debug-tools/package.nix
+++ b/pkgs/by-name/am/amd-debug-tools/package.nix
@@ -9,13 +9,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "amd-debug-tools";
-  version = "0.2.22";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchgit {
     url = "https://git.kernel.org/pub/scm/linux/kernel/git/superm1/amd-debug-tools.git";
     tag = finalAttrs.version;
-    hash = "sha256-k1BRhfaoPGUi4S1njE1qYjvd4fO0Pkzl0iTy8Tkn0tk=";
+    hash = "sha256-W0EvYzOBLngxFpoE86t1fowuTIp+jM5bxe64d3SRaoo=";
   };
 
   build-system = with python3Packages; [
@@ -29,9 +29,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     matplotlib
     packaging
     pandas
+    plotly
     pyudev
     seaborn
     tabulate
+    textual
   ];
 
   # Not available in nixpkgs as of 2025-11-15.
