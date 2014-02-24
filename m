From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] match systemd style and silent curl progress bar during startup check
Date: Mon, 24 Feb 2014 23:31:58 +0000
Message-ID: <1831.patch.292ece425e43@nixpkgs.nixlore.dev>
In-Reply-To: <1831@nixpkgs.nixlore.dev>
References: <1831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1831/commits/292ece425e430a297eec2c3044f43e264f3b8dd3
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/jenkins/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index 330dbab14e7e..6e3f6abbb870 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -61,7 +61,7 @@ in {
     users.jenkins.enable = true;
 
     systemd.services.jenkins = {
-      description = "jenkins continuous integration server";
+      description = "Jenkins Continuous Integration Server";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
 
@@ -76,11 +76,11 @@ in {
       '';
 
       postStart = ''
-        until ${pkgs.curl}/bin/curl -L localhost:${toString cfg.port} ; do
+        until ${pkgs.curl}/bin/curl -s -L localhost:${toString cfg.port} ; do
           sleep 10
         done
         while true ; do
-          index=`${pkgs.curl}/bin/curl -L localhost:${toString cfg.port}`
+          index=`${pkgs.curl}/bin/curl -s -L localhost:${toString cfg.port}`
           if [[ !("$index" =~ 'Please wait while Jenkins is restarting' ||
                   "$index" =~ 'Please wait while Jenkins is getting ready to work') ]]; then
             exit 0
