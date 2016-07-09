From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildEnv: don't create directory if it already exists
Date: Sat, 09 Jul 2016 20:52:52 +0000
Message-ID: <16821.patch.852c478c459e@nixpkgs.nixlore.dev>
In-Reply-To: <16821@nixpkgs.nixlore.dev>
References: <16821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16821/commits/852c478c459e5e0264f9db1188b7636f3535ee37
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch fixes #16614.

The issue was caused by the fact that both `/share` and
`/share/fish/vendor_completions.d` end in the `pathsToLink`. The
`pkgs/build-support/buildenv/builder.pl` creates `/share`, then links
`/share/fish` under `/share` and then tries to create the directory
`/share/fish/vendor_completions.d` and fails because it already exists.

The simplest way to reproduce the issue is to build the next Nix
expression:

```nix
let pkgs = import <nixpkgs> { };
in pkgs.buildEnv {
  name = "buildenv-issue";

  paths = [
    pkgs.fish
    pkgs.vim
  ];

  pathsToLink = [
    "/share"
    "/share/fish/vendor_completions.d"
  ];
}
```

This patch makes buildEnv check if directory already exists before
trying to create it.
---
 pkgs/build-support/buildenv/builder.pl | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
index f6cfe52dc318..41d150d76d7a 100755
--- a/pkgs/build-support/buildenv/builder.pl
+++ b/pkgs/build-support/buildenv/builder.pl
@@ -182,8 +182,12 @@ foreach my $relName (sort keys %symlinks) {
     my $abs = "$out" . "$extraPrefix" . "/$relName";
     next unless isInPathsToLink $relName;
     if ($target eq "") {
-        #print "creating directory $relName\n";
-        mkpath $abs or die "cannot create directory `$abs': $!";
+        if (!-d $abs) {
+            #print "creating directory $relName\n";
+            mkpath $abs or die "cannot create directory `$abs': $!";
+        } else {
+            #print "$relName exists, skipping\n";
+        }
     } else {
         #print "creating symlink $relName to $target\n";
         symlink $target, $abs ||
