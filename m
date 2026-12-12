From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mesh-llm: run the previously skipped tests
Date: Sat, 12 Dec 2026 08:51:59 +0000
Message-ID: <601200.patch.ab901efbebef@nixpkgs.nixlore.dev>
In-Reply-To: <601200@nixpkgs.nixlore.dev>
References: <601200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601200/commits/ab901efbebef99bbd076ac6634a5d6d0f5d6fc12
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/me/mesh-llm/package.nix | 13 -------------
 1 file changed, 13 deletions(-)

diff --git a/pkgs/by-name/me/mesh-llm/package.nix b/pkgs/by-name/me/mesh-llm/package.nix
index 5f69d88ea80e..c7b08e72db8a 100644
--- a/pkgs/by-name/me/mesh-llm/package.nix
+++ b/pkgs/by-name/me/mesh-llm/package.nix
@@ -108,19 +108,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # LTO and one codegen unit, which needs more memory than a builder may have.
   checkType = "debug";
   cargoTestFlags = [ "--workspace" ];
-  checkFlags = [
-    # Uses a 2 s SSE response timeout across two test servers, which misses
-    # under workspace test load on loaded builders.
-    "--skip=logs_events_sends_semantic_replay_and_fans_out_live_updates"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # Spawns /bin/chmod and /bin/ls, which are absent in strict darwin
-    # sandboxes (https://github.com/Mesh-LLM/mesh-llm/issues/2740).
-    "--skip=a_replaced_file_does_not_take_the_directory_inherited_acl_on_macos"
-    # Runs a copy of the test binary and deletes it; on the darwin builder the
-    # process is reported gone right after the delete.
-    "--skip=a_running_process_keeps_its_identity_when_its_executable_is_renamed_or_deleted"
-  ];
 
   # The web console, embedded into the binary by the default web-ui feature.
   pnpmRoot = "mesh/crates/mesh-llm-ui";
