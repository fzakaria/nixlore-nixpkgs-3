From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CONTRIBUTING.md: suggest 'bump' in version bump commit messages
Date: Sat, 04 Jul 2015 17:52:23 +0000
Message-ID: <8640.patch.77a338558a6b@nixpkgs.nixlore.dev>
In-Reply-To: <8640@nixpkgs.nixlore.dev>
References: <8640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8640/commits/77a338558a6b57d0b5cd8eb04e965de8fd683d9c
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a word like 'bump' in the commit message it is easy to filter git
log for version changes, similarly to how it is easy to find new
packages by searching for 'init at'.
---
 CONTRIBUTING.md | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
index 764508ca25f0..3f8c12d5e65b 100644
--- a/CONTRIBUTING.md
+++ b/CONTRIBUTING.md
@@ -26,13 +26,13 @@
 * Format the commit in a following way:
 
         ```
-        (pkg-name | service-name): (from -> to | init at version | refactor | etc)
+        (pkg-name | service-name): (bump from -> to | init at version | refactor | etc)
 
         Additional information.
         ```
   * Examples:
     * `nginx: init at 2.0.1`
-    * `firefox: 3.0 -> 3.1.1`
+    * `firefox: bump 3.0 -> 3.1.1`
     * `hydra service: add bazBaz option`
     * `nginx service: refactor config generation`
 * Test your changes. If you work with
@@ -56,7 +56,7 @@
 * Push your changes to your fork of nixpkgs.
 * Create pull request:
   * Write the title in format `(pkg-name | service): improvement`.
-    * If you update the pkg, write versions `from -> to`.
+    * If you update the pkg, write versions `bump from -> to`.
   * Write in comment if you have tested your patch. Do not rely much on `TravisCI`.
   * If you make an improvement, write about your motivation.
   * Notify maintainers of the package. For example add to the message: `cc @jagajaga @domenkozar`.
