From: "Simon Lackerbauer" <simon@lackerbauer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] gitlab-module: fix hooks links for older repositories
Date: Mon, 13 Nov 2017 04:21:48 +0000
Message-ID: <31586.patch.aac85e1b7789@nixpkgs.nixlore.dev>
In-Reply-To: <31586@nixpkgs.nixlore.dev>
References: <31586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31586/commits/aac85e1b77893c49c685339bb125291151e228d9
X-GitHub-Login: jascase901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 414720709bd11d6919007fdb99e3036645f7eff2)
---
 nixos/modules/services/misc/gitlab.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 14c184c3d685..1399a36ffeed 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -632,6 +632,11 @@ in {
           touch "${cfg.statePath}/db-seeded"
         fi
 
+        # The gitlab:shell:create_hooks task seems broken for fixing links
+        # so we instead delete all the hooks and create them anew
+        rm ${cfg.statePath}/repositories/**/*.git/hooks
+        ${gitlab-rake}/bin/gitlab-rake gitlab:shell:create_hooks RAILS_ENV=production
+
         # Change permissions in the last step because some of the
         # intermediary scripts like to create directories as root.
         chown -R ${cfg.user}:${cfg.group} ${cfg.statePath}
