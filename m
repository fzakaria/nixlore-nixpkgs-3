From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jenkins: Include Deja-Vu fonts in system environment to silence jenkins warning.
Date: Sun, 18 Mar 2018 05:21:18 +0000
Message-ID: <37297.patch.241160aacc84@nixpkgs.nixlore.dev>
In-Reply-To: <37297@nixpkgs.nixlore.dev>
References: <37297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37297/commits/241160aacc8433de07b5d71be98e3c3b677c0533
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/jenkins/default.nix      | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/jenkins/default.nix b/nixos/modules/services/continuous-integration/jenkins/default.nix
index 54047a50caa6..84e3fec5c40b 100644
--- a/nixos/modules/services/continuous-integration/jenkins/default.nix
+++ b/nixos/modules/services/continuous-integration/jenkins/default.nix
@@ -145,6 +145,11 @@ in {
   };
 
   config = mkIf cfg.enable {
+    # server references the dejavu fonts
+    environment.systemPackages = [
+      pkgs.dejavu_fonts
+    ];
+
     users.extraGroups = optional (cfg.group == "jenkins") {
       name = "jenkins";
       gid = config.ids.gids.jenkins;
