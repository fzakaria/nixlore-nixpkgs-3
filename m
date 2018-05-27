From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] warning differently about collisions of identical paths
Date: Sun, 27 May 2018 17:16:15 +0000
Message-ID: <41144.patch.388a3b67124e@nixpkgs.nixlore.dev>
In-Reply-To: <41144@nixpkgs.nixlore.dev>
References: <41144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41144/commits/388a3b67124e4617751f4c4b8b739e617e663f02
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

such collisions are still a concern, but not as severe as collisions
between non-identical paths.
---
 pkgs/build-support/buildenv/builder.pl | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index 678f5a3fe9e6..8ac8c244cedf 100755
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -111,7 +111,11 @@ sub findFiles {
 
     unless (-d $target && ($oldTarget eq "" || -d $oldTarget)) {
         if ($ignoreCollisions) {
-            warn "collision between `$target' and `$oldTarget'\n" if $ignoreCollisions == 1;
+            if (checkCollision($oldTarget, $target)) {
+                print STDERR "collision between paths `$target' and `$oldTarget' with identical content\n";
+            } else {
+                warn "collision between `$target' and `$oldTarget'\n" if $ignoreCollisions == 1;
+            }
             return;
         } elsif ($checkCollisionContents && checkCollision($oldTarget, $target)) {
             return;
