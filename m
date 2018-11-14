From: "Dzmitry Sudnik" <dimafirst@tut.by>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exhibitor: fix paths for zookeeper shell scripts to point to local folders
Date: Wed, 14 Nov 2018 15:07:50 +0000
Message-ID: <50352.patch.1e3a4d644a59@nixpkgs.nixlore.dev>
In-Reply-To: <50352@nixpkgs.nixlore.dev>
References: <50352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50352/commits/1e3a4d644a59c3de0bb2ba5f6c7e16619ac7fd03
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5517661935afd26333554c6a0006b40f00482b8b)
---
 nixos/modules/services/misc/exhibitor.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/misc/exhibitor.nix b/nixos/modules/services/misc/exhibitor.nix
index a90c7f402e7f..665084a8ae05 100644
--- a/nixos/modules/services/misc/exhibitor.nix
+++ b/nixos/modules/services/misc/exhibitor.nix
@@ -405,6 +405,9 @@ in
         cp -Rf ${pkgs.zookeeper}/* ${cfg.baseDir}/zookeeper
         chown -R zookeeper ${cfg.baseDir}/zookeeper/conf
         chmod -R u+w ${cfg.baseDir}/zookeeper/conf
+        replace_what=$(echo ${pkgs.zookeeper} | sed 's/[\/&]/\\&/g')
+        replace_with=$(echo ${cfg.baseDir}/zookeeper | sed 's/[\/&]/\\&/g')
+        sed -i 's/'"$replace_what"'/'"$replace_with"'/g' ${cfg.baseDir}/zookeeper/bin/zk*.sh
       '';
     };
     users.users = singleton {
