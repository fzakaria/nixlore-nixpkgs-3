From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add a branch-restore.sh script for restoring branches after accidental deletion
Date: Mon, 30 Oct 2017 16:05:14 +0000
Message-ID: <30976.patch.26756094a0a3@nixpkgs.nixlore.dev>
In-Reply-To: <30976@nixpkgs.nixlore.dev>
References: <30976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30976/commits/26756094a0a38f20ac657a9c0e8fb739c2b8fa64
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has happened a few times that branches get accidentally deleted in
mass. This script pushes all branches that are known to be at `origin`
and pushes them back to `origin`.
---
 maintainers/scripts/branch-restore.sh | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100755 maintainers/scripts/branch-restore.sh

diff --git a/maintainers/scripts/branch-restore.sh b/maintainers/scripts/branch-restore.sh
new file mode 100755
index 000000000000..f501a6b02df3
--- /dev/null
+++ b/maintainers/scripts/branch-restore.sh
@@ -0,0 +1,18 @@
+#!/bin/sh
+
+
+sendto="git@github.com:nixos/nixpkgs.git"
+
+IFS=$'\n'
+for branch in $(git branch -r | grep origin | grep -v master | grep -v HEAD); do
+    origin=$(echo "$branch" | xargs echo)
+    branch=$(echo "$branch" | xargs echo | sed -e 's#^origin/##')
+
+    echo "Starting $origin -> $branch"
+    git checkout "$origin"
+    git checkout -b "$branch"
+    git push "$sendto" "$branch"
+
+
+    printf "\n\n\n\n"
+done
