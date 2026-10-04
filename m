From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/52] rio: run the context tests again
Date: Sun, 04 Oct 2026 18:44:02 +0000
Message-ID: <570239.patch.66be81f7b5b1@nixpkgs.nixlore.dev>
In-Reply-To: <570239@nixpkgs.nixlore.dev>
References: <570239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570239/commits/66be81f7b5b158e8432def5f3d70c2448b87be0e
X-GitHub-Login: lennartmueh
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
index df4b3545db62..0814483d0d17 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -104,15 +104,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
   nativeCheckInputs = [ writableTmpDirAsHomeHook ];
 
   postInstall = ''
