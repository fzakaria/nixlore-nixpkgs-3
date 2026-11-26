From: "Santiago Fraire Willemoes" <santiwilly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] CONTRIBUTING: Use master to speedup fetch
Date: Thu, 26 Nov 2026 14:41:15 +0000
Message-ID: <593662.patch.e1bbd2e774b1@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/e1bbd2e774b13055cfb9e37ca74967b79356f2e6
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144115.AxUoXvMKBQqrKcTe9AM8_jnScos30byFj6jty8Ej37g@z>

---
 CONTRIBUTING.md | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 9692e1769d78..dac6bd82b943 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -47,7 +47,7 @@ This section describes how changes can be proposed with a pull request (PR).
 
    ```bash
    # Make sure you have the latest changes from upstream Nixpkgs
-   git fetch upstream
+   git fetch upstream master
 
    # Create and switch to a new branch, based on the base branch in Nixpkgs
    git switch --create update-hello upstream/master
@@ -117,8 +117,9 @@ This section describes how changes can be proposed with a pull request (PR).
    - If there are merge conflicts, you will have to [rebase the branch](https://git-scm.com/book/en/v2/Git-Branching-Rebasing) onto the current **base branch**.
      Sometimes this can be done [on GitHub directly](https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/keeping-your-pull-request-in-sync-with-the-base-branch#updating-your-pull-request-branch).
      To rebase locally:
-     ```
-     git fetch upstream
+
+     ```bash
+     git fetch upstream master
      git rebase upstream/master
      git push --force-with-lease
      ```
