From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] gitlab: make systemd create /run directory for us
Date: Thu, 24 May 2018 10:05:25 +0000
Message-ID: <41017.patch.d4654819bb86@nixpkgs.nixlore.dev>
In-Reply-To: <41017@nixpkgs.nixlore.dev>
References: <41017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41017/commits/d4654819bb86ba3b2a9df15aca9c94ca6d3edda2
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index be13fed860bd..d630075c6d3d 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -511,12 +511,7 @@ in {
         openssh
         gitlab-workhorse
       ];
-      preStart = ''
-        mkdir -p /run/gitlab
-        chown ${cfg.user}:${cfg.group} /run/gitlab
-      '';
       serviceConfig = {
-        PermissionsStartOnly = true; # preStart must be run as root
         Type = "simple";
         User = cfg.user;
         Group = cfg.group;
@@ -568,7 +563,6 @@ in {
         # The uploads directory is hardcoded somewhere deep in rails. It is
         # symlinked in the gitlab package to /run/gitlab/uploads to make it
         # configurable
-        mkdir -p /run/gitlab
         mkdir -p ${cfg.statePath}/{log,uploads}
         ln -sf ${cfg.statePath}/log /run/gitlab/log
         ln -sf ${cfg.statePath}/uploads /run/gitlab/uploads
@@ -645,6 +639,7 @@ in {
       '';
 
       serviceConfig = {
+        RuntimeDirectory = "gitlab";
         PermissionsStartOnly = true; # preStart must be run as root
         Type = "simple";
         User = cfg.user;
