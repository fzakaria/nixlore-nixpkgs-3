From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] renode-dts2repl: don't check Python metadata
Date: Thu, 24 Dec 2026 21:19:12 +0000
Message-ID: <607046.patch.f31ee8e16f63@nixpkgs.nixlore.dev>
In-Reply-To: <607046@nixpkgs.nixlore.dev>
References: <607046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607046/commits/f31ee8e16f63f1d88599b7116d64ed971dc04015
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package name is renode-dts2repl, but the Python project name is
dts2repl. pythonMetadataCheckPhase fails on this name difference, so
the build fails on master.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 0289ed04ffaf7108ca531a3334b1b99abf68202c)
---
 pkgs/by-name/re/renode-dts2repl/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/renode-dts2repl/package.nix b/pkgs/by-name/re/renode-dts2repl/package.nix
index 85b51bf71394..c4e8eb8277fc 100644
--- a/pkgs/by-name/re/renode-dts2repl/package.nix
+++ b/pkgs/by-name/re/renode-dts2repl/package.nix
@@ -24,6 +24,8 @@ python3.pkgs.buildPythonApplication {
 
   pythonImportsCheck = [ "dts2repl" ];
 
+  dontCheckPythonMetadata = true;
+
   passthru.updateScript = unstableGitUpdater { };
 
   meta = {
