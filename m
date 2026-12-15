From: "b12f" <github@benjaminbaedorf.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forgejo-runner: allow uuid to be null
Date: Tue, 15 Dec 2026 22:55:02 +0000
Message-ID: <602985.patch.c73082e633d6@nixpkgs.nixlore.dev>
In-Reply-To: <602985@nixpkgs.nixlore.dev>
References: <602985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602985/commits/c73082e633d6968eddab0ef811ba3c712e38994e
X-GitHub-Login: b12f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables automatic runner registration.

The UUID will be written into a file. The path of the file can then be passed to the runner via the `secrets.server.connections.$name.uuid_url` option.
---
 .../modules/services/continuous-integration/forgejo-runner.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/forgejo-runner.nix b/nixos/modules/services/continuous-integration/forgejo-runner.nix
index 271f7be14c88..715f6a49b295 100644
--- a/nixos/modules/services/continuous-integration/forgejo-runner.nix
+++ b/nixos/modules/services/continuous-integration/forgejo-runner.nix
@@ -283,7 +283,7 @@ in
                                   '';
                                 };
                                 uuid = mkOption {
-                                  type = types.str;
+                                  type = types.nullOr types.str;
                                   example = "c9e50be9-a7c3-4aee-ba35-624c4ff8c519";
                                   description = ''
                                     UUID of this runner.
