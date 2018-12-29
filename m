From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitlab-runner: Allow reload instead of restart on configuration change
Date: Sat, 29 Dec 2018 16:35:24 +0000
Message-ID: <53048.patch.510631bafd30@nixpkgs.nixlore.dev>
In-Reply-To: <53048@nixpkgs.nixlore.dev>
References: <53048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53048/commits/510631bafd30ffd423df84fa59d8763cf51ddfdd
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We place the configuration in the service's state directory to allow reloading.
---
 .../services/continuous-integration/gitlab-runner.nix       | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
index a0aff1b8b5b9..649a45381d62 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner.nix
@@ -116,10 +116,14 @@ in
         ++ optional hasDocker "docker.service";
       requires = optional hasDocker "docker.service";
       wantedBy = [ "multi-user.target" ];
+      preStart = "cp ${configFile} /var/lib/gitlab-runner/config.toml";
+      reload = "cp ${configFile} /var/lib/gitlab-runner/config.toml";
+      reloadIfChanged = true;
       serviceConfig = {
+        StateDirectory = "gitlab-runner";
         ExecStart = ''${cfg.package.bin}/bin/gitlab-runner run \
           --working-directory ${cfg.workDir} \
-          --config ${configFile} \
+          --config /var/lib/gitlab-runner/config.toml \
           --service gitlab-runner \
           --user gitlab-runner \
         '';
