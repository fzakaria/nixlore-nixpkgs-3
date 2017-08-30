From: "Pascal Bach" <pascal.bach@siemens.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitlab-runner service: honor proxy variables
Date: Wed, 30 Aug 2017 12:01:26 +0000
Message-ID: <28741.patch.73c4a3f641ee@nixpkgs.nixlore.dev>
In-Reply-To: <28741@nixpkgs.nixlore.dev>
References: <28741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28741/commits/73c4a3f641ee2d3af2e0ff5f70fd8f1e373a934a
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/continuous-integration/gitlab-runner.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
index ce0583dad54d..b18221456cbd 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner.nix
@@ -100,6 +100,7 @@ in
 
   config = mkIf cfg.enable {
     systemd.services.gitlab-runner = {
+      environment = config.networking.proxy.envVars;
       description = "Gitlab Runner";
       after = [ "network.target" ]
         ++ optional hasDocker "docker.service";
