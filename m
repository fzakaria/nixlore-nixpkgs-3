From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: break with a proper error if one path is actually a file
Date: Tue, 19 Feb 2019 15:34:48 +0000
Message-ID: <55372.c465179977@nixpkgs.nixlore.dev>
In-Reply-To: <55372@nixpkgs.nixlore.dev>
References: <55372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55372#issuecomment-465179977
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a look at the `buildEnv` script, it seems as `findFiles` can be called with a file as `$target` and stops before reaching the collision checks (which broke with a file as argument as described in this PR).

It seems as if a file is passed to `paths` and `$oldTarget` is empty, a store path which is a file is attempted to be placed into the env. It works now with the following patch locally:

``` diff
diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index 1f77edf86cb..98442216fcd 100755
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -84,10 +84,6 @@ sub checkCollision {
 sub findFiles {
     my ($relName, $target, $baseName, $ignoreCollisions, $checkCollisionContents, $priority) = @_;
 
-    if (-f $target) {
-        die "Path $target is a file and can't be merged into an environment using pkgs.buildEnv!";
-    }
-
     # Urgh, hacky...
     return if
         $relName eq "/propagated-build-inputs" ||
@@ -107,6 +103,12 @@ sub findFiles {
         return;
     }
 
+    # If target is a file and the old target is defined and empty it means that a store
+    # path represented by $target is a file and can't be merged into the environment.
+    if (-f $target && defined $oldTarget && $oldTarget eq "") {
+        die "Path $target is a file and can't be merged into an environment using pkgs.buildEnv!";
+    }
+
     # If target already exists as a symlink to a file (not a
     # directory) in a higher-priority package, skip.
     if (defined $oldTarget && $priority > $oldPriority && $oldTarget ne "" && ! -d $oldTarget) {
```

If this seems fine for you @vcunat, I'd file a new patch :)
