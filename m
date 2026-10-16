From: "kleinbem" <martin.kleinberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buzz-cli: add the buzz-relay NixOS test
Date: Fri, 16 Oct 2026 15:28:37 +0000
Message-ID: <574877.patch.f65a34d530f2@nixpkgs.nixlore.dev>
In-Reply-To: <574877@nixpkgs.nixlore.dev>
References: <574877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574877/commits/f65a34d530f2ac213266544e5c244326bd56037c
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sends and reads a message with buzz on a closed relay.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bu/buzz-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/bu/buzz-cli/package.nix b/pkgs/by-name/bu/buzz-cli/package.nix
index 8947a12113a0..aa5df989faef 100644
--- a/pkgs/by-name/bu/buzz-cli/package.nix
+++ b/pkgs/by-name/bu/buzz-cli/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   lib,
   nix-update-script,
+  nixosTests,
   pkg-config,
   runCommand,
   rustPlatform,
@@ -62,6 +63,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "^desktop-v(\\d+\\.\\d+\\.\\d+)$"
       ];
     };
+    # Sends and reads a message on a closed relay as a member.
+    tests.buzz-relay = nixosTests.buzz-relay;
     # `buzz pack` works without a relay: a minimal persona pack validates and
     # inspects, and one that points at a missing persona file is rejected.
     tests.persona-pack = runCommand "buzz-cli-persona-pack" { } ''
