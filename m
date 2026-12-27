From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rio: run the context tests again
Date: Sun, 27 Dec 2026 09:37:36 +0000
Message-ID: <607973.patch.45d1a3db08e8@nixpkgs.nixlore.dev>
In-Reply-To: <607973@nixpkgs.nixlore.dev>
References: <607973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607973/commits/45d1a3db08e80185f51b9e992c3e0c6e4b637725
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream fixed the SIGHUP to PID 1 from dropped dead contexts in
https://github.com/raphamorim/rio/pull/1842, which supersedes #1812.
All 314 rioterm tests pass in the sandbox.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ri/rio/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index ee198f9125f5..4fe86be71b0c 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -103,15 +103,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "rioterm"
   ];
 
-  checkFlags = [
-    # These build "dead" contexts, which carry the placeholder shell PID 1.
-    # Dropping one sends SIGHUP to that PID, and the builder is PID 1 inside the
-    # sandbox, so the tests kill the build. Workaround until
-    # https://github.com/raphamorim/rio/pull/1812 is merged.
-    "--skip=context::test::"
-    "--skip=context::title::test::test_update_title"
-  ];
-
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
