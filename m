From: "matthieu-db" <170411151+matthieu-db@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitea-actions-runner: add git to the runner unit PATH
Date: Wed, 09 Dec 2026 12:05:30 +0000
Message-ID: <599797.patch.d2e8cf949c83@nixpkgs.nixlore.dev>
In-Reply-To: <599797@nixpkgs.nixlore.dev>
References: <599797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599797/commits/d2e8cf949c8309a904260f3afe88ff62cfbc92f8
X-GitHub-Login: matthieu-db
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gitea-runner 6 replaced the vendored go-git library with the git CLI: it
clones action repositories and reusable workflows from the runner host,
 (`exec.CommandContext(ctx, "git", ...)` in
act/common/git/git.go). For example,
`Prepare all required actions` fails with

    git clone --no-checkout https://github.com/actions/checkout ...:
    exec: "git": executable file not found in $PATH
---
 .../services/continuous-integration/gitea-actions-runner.nix    | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
index 35045850bead..fedae1778166 100644
--- a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
@@ -252,6 +252,8 @@ in
               with pkgs;
               [
                 coreutils
+                # Needed by the runner to fetch actions
+                gitMinimal
               ]
               ++ lib.optionals wantsHost instance.hostPackages;
             serviceConfig = {
