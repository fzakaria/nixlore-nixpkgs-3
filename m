From: "Alexey Lebedeff" <binarin@binarin.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gitlab: fix module and corresponding test
Date: Fri, 20 Jul 2018 11:09:05 +0000
Message-ID: <43844.patch.bc7a0910e092@nixpkgs.nixlore.dev>
In-Reply-To: <43844@nixpkgs.nixlore.dev>
References: <43844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43844/commits/bc7a0910e0924053faa33dc89939e2ee1cd08acd
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes some things I've encountered while trying to use this module:
- uploads symlink from store was broken, causing migrations on fresh
  installation to fail
- Get `lib` folder from configured package, not from a global `gitlab`
  one
- Increase memory limit, so the test will be able to pass
---
 nixos/modules/services/misc/gitlab.nix | 6 +++++-
 nixos/release.nix                      | 2 +-
 nixos/tests/gitlab.nix                 | 4 ++--
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index d81aa5643e53..b5099e00666a 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -569,6 +569,10 @@ in {
         ${pkgs.openssl}/bin/openssl rand -hex 32 > ${cfg.statePath}/config/gitlab_shell_secret
 
         mkdir -p /run/gitlab
+
+        mkdir -p ${cfg.statePath}/uploads
+        ln -sf ${cfg.statePath}/uploads /run/gitlab/uploads
+
         mkdir -p ${cfg.statePath}/log
         [ -d /run/gitlab/log ] || ln -sf ${cfg.statePath}/log /run/gitlab/log
         [ -d /run/gitlab/tmp ] || ln -sf ${cfg.statePath}/tmp /run/gitlab/tmp
@@ -590,7 +594,7 @@ in {
         if [ -e ${cfg.statePath}/lib ]; then
           rm ${cfg.statePath}/lib
         fi
-        ln -sf ${pkgs.gitlab}/share/gitlab/lib ${cfg.statePath}/lib
+        ln -sf ${cfg.packages.gitlab}/share/gitlab/lib ${cfg.statePath}/lib
         cp ${cfg.packages.gitlab}/share/gitlab/VERSION ${cfg.statePath}/VERSION
 
         # JSON is a subset of YAML
diff --git a/nixos/release.nix b/nixos/release.nix
index cce2c54f02bf..03329d84a8f3 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -297,7 +297,7 @@ in rec {
   tests.fsck = callTest tests/fsck.nix {};
   tests.fwupd = callTest tests/fwupd.nix {};
   tests.gdk-pixbuf = callTest tests/gdk-pixbuf.nix {};
-  #tests.gitlab = callTest tests/gitlab.nix {};
+  tests.gitlab = callTest tests/gitlab.nix {};
   tests.gitolite = callTest tests/gitolite.nix {};
   tests.gjs = callTest tests/gjs.nix {};
   tests.gocd-agent = callTest tests/gocd-agent.nix {};
diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index 3af2cbcd0988..e26488629ab9 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -7,8 +7,8 @@ import ./make-test.nix ({ pkgs, ...} : {
   };
 
   nodes = {
-    gitlab = { ... }: {
-      virtualisation.memorySize = 768;
+    gitlab = { config, ... }: {
+      virtualisation.memorySize = 2048;
 
       services.nginx = {
         enable = true;
