From: "Augustin Borsu" <a.borsu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jenkins-job-builder fix: use prefix and host from jenkins cfg
Date: Wed, 23 Dec 2015 08:35:52 +0000
Message-ID: <11897.patch.1ba28a318ba3@nixpkgs.nixlore.dev>
In-Reply-To: <11897@nixpkgs.nixlore.dev>
References: <11897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11897/commits/1ba28a318ba39eebec3388f15c342fdb016a1c90
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/jenkins/job-builder.nix     | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/jenkins/job-builder.nix b/nixos/modules/services/continuous-integration/jenkins/job-builder.nix
index ec15a6a3d706..1f65db4ce956 100644
--- a/nixos/modules/services/continuous-integration/jenkins/job-builder.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/job-builder.nix
@@ -144,7 +144,7 @@ in {
             done
 
             echo "Asking Jenkins to reload config"
-            curl --silent -X POST http://localhost:${toString jenkinsCfg.port}/reload
+            curl --silent -X POST http://${jenkinsCfg.host}:${toString jenkinsCfg.port}${jenkinsCfg.prefix}/reload
           '';
       serviceConfig = {
         User = jenkinsCfg.user;
