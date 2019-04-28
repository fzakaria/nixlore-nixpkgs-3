From: "Ambroz Bizjak" <abizjak.pro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: Don't warn about collisions if contents match when ignoreCollisions=true.
Date: Sun, 28 Apr 2019 10:43:55 +0000
Message-ID: <60365.patch.8734c750cbb1@nixpkgs.nixlore.dev>
In-Reply-To: <60365@nixpkgs.nixlore.dev>
References: <60365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60365/commits/8734c750cbb1c3addd8a888ad3cee4ce82bc326d
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This prevents giving many false-positive collision warnings to NixOS users and makes it easier to find real collisions that should be addressed.

Contents are checked only if checkCollisionContents is true, which is the case for the NixOS system-path by default. If
checkCollisionContents is false, there is still a warning for every collision.
---
 pkgs/build-support/buildenv/builder.pl  | 12 +++++-------
 pkgs/build-support/buildenv/default.nix |  8 +++++---
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index b699d762d29c..566a9cc7602d 100755
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -122,14 +122,12 @@ sub findFiles {
     }
 
     unless (-d $target && ($oldTarget eq "" || -d $oldTarget)) {
-        if ($ignoreCollisions) {
-            warn "collision between `$target' and `$oldTarget'\n" if $ignoreCollisions == 1;
-            return;
-        } elsif ($checkCollisionContents && checkCollision($oldTarget, $target)) {
-            return;
-        } else {
-            die "collision between `$target' and `$oldTarget'\n";
+        if (!$checkCollisionContents || !checkCollision($oldTarget, $target)) {
+            my $collisionMessage = "collision between `$target' and `$oldTarget'\n";
+            die $collisionMessage unless $ignoreCollisions;
+            warn $collisionMessage;
         }
+        return;
     }
 
     findFilesInDir($relName, $oldTarget, $ignoreCollisions, $checkCollisionContents, $oldPriority) unless $oldTarget eq "";
diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
index 7f2427777f92..fa89ecf0c6d4 100644
--- a/pkgs/build-support/buildenv/default.nix
+++ b/pkgs/build-support/buildenv/default.nix
@@ -14,11 +14,13 @@ lib.makeOverridable
 , # The paths to symlink.
   paths
 
-, # Whether to ignore collisions or abort.
+, # Whether to ignore (and just warn) or abort if there is a collision. Note
+  # that what is considered a collision is affected by checkCollisionContents.
   ignoreCollisions ? false
 
-, # If there is a collision, check whether the contents and permissions match
-  # and only if not, throw a collision error.
+, # Whether to check file contents and attributes to decide if something is
+  # a collision. If this is true, then when two packages have a colliding file
+  # with the same content and attributes, it is not considered a collision.
   checkCollisionContents ? true
 
 , # The paths (relative to each element of `paths') that we want to
