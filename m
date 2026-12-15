From: "Brenton Simpson" <appsforartists@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests.gitlab: fix sidekiq starvation and SSH key race
Date: Tue, 15 Dec 2026 06:05:12 +0000
Message-ID: <602647.patch.cb515143eb65@nixpkgs.nixlore.dev>
In-Reply-To: <602647@nixpkgs.nixlore.dev>
References: <602647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602647/commits/cb515143eb65a606e80bea350dfacf5c0c2fe1af
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Google Gemini 4
---
 nixos/tests/gitlab/gitlab.nix | 10 +++++++---
 nixos/tests/gitlab/runner.nix |  5 +++--
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/gitlab/gitlab.nix b/nixos/tests/gitlab/gitlab.nix
index 9461d8b953a6..39cfed65f842 100644
--- a/nixos/tests/gitlab/gitlab.nix
+++ b/nixos/tests/gitlab/gitlab.nix
@@ -128,8 +128,9 @@ in
             externalPort = 443;
           };
 
-          # reduce memory usage
-          sidekiq.concurrency = 1;
+          # reduce memory usage (keep >= 2: Authz::ProjectAuthorizations::RefreshWorker
+          # holds one thread polling since GitLab 19.6)
+          sidekiq.concurrency = 2;
           puma.workers = 2;
         };
       };
@@ -225,7 +226,7 @@ in
       test =
         doSetup:
         ''
-          GIT_SSH_COMMAND = "ssh -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=/dev/null"
+          GIT_SSH_COMMAND = "ssh -o BatchMode=yes -o StrictHostKeyChecking=accept-new -o UserKnownHostsFile=/dev/null"
 
           gitlab.succeed(
               "curl -isSf http://gitlab | grep -i location | grep http://gitlab/users/sign_in"
@@ -271,6 +272,9 @@ in
                       http://gitlab/api/v4/user/keys)" = "201" ]
                   """
               )
+              gitlab.wait_until_succeeds(
+                  "test -s ${nodes.gitlab.services.gitlab.statePath}/home/.ssh/authorized_keys"
+              )
 
           with subtest("Create a new repository"):
               # Alice creates a new repository
diff --git a/nixos/tests/gitlab/runner.nix b/nixos/tests/gitlab/runner.nix
index 86786f8e6831..7984b1f7bcb9 100644
--- a/nixos/tests/gitlab/runner.nix
+++ b/nixos/tests/gitlab/runner.nix
@@ -112,8 +112,9 @@ in
             activeRecordSaltFile = pkgs.writeText "arsalt" "QkgR9CfFU3MXEWGqa7LbP24AntK5ZeYw";
           };
 
-          # reduce memory usage
-          sidekiq.concurrency = 1;
+          # reduce memory usage (keep >= 2: Authz::ProjectAuthorizations::RefreshWorker
+          # holds one thread polling since GitLab 19.6)
+          sidekiq.concurrency = 2;
           puma.workers = 2;
         };
       };
