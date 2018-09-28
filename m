From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use systemd-tmpfiles to manage /etc symlinks
Date: Fri, 28 Sep 2018 06:12:34 +0000
Message-ID: <47453.patch.9c0269647bce@nixpkgs.nixlore.dev>
In-Reply-To: <47453@nixpkgs.nixlore.dev>
References: <47453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47453/commits/9c0269647bce76797464da94e05ef2e164290f35
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This eliminates a Perl script from NixOS activation; most of the
necessary functionality is already in systemd.
---
 .../doc/manual/development/building-parts.xml |   6 +-
 nixos/modules/system/activation/top-level.nix |   2 +-
 nixos/modules/system/etc/etc-tmpfiles.sh      |  18 +++
 nixos/modules/system/etc/etc.nix              |  45 +++---
 nixos/modules/system/etc/make-etc.sh          |  46 ------
 nixos/modules/system/etc/migrate-tmpfiles.sh  |  33 +++++
 nixos/modules/system/etc/setup-etc.pl         | 140 ------------------
 7 files changed, 82 insertions(+), 208 deletions(-)
 create mode 100755 nixos/modules/system/etc/etc-tmpfiles.sh
 delete mode 100644 nixos/modules/system/etc/make-etc.sh
 create mode 100755 nixos/modules/system/etc/migrate-tmpfiles.sh
 delete mode 100644 nixos/modules/system/etc/setup-etc.pl

diff --git a/nixos/doc/manual/development/building-parts.xml b/nixos/doc/manual/development/building-parts.xml
index b4791b72970f..7d2febb65998 100644
--- a/nixos/doc/manual/development/building-parts.xml
+++ b/nixos/doc/manual/development/building-parts.xml
@@ -44,12 +44,12 @@ $ nix-build -A system</screen>
    </varlistentry>
    <varlistentry>
     <term>
-     <varname>system.build.etc</varname>
+     <varname>system.build.etc-tmpfiles</varname>
     </term>
     <listitem>
      <para>
-      A tree of symlinks that form the static parts of
-      <filename>/etc</filename>.
+      A <command>tmpfiles.d(5)</command>-formatted file specifying what
+      must be in <filename>/etc</filename>.
      </para>
     </listitem>
    </varlistentry>
diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
index 413543df88c6..c1c3d7a0741a 100644
--- a/nixos/modules/system/activation/top-level.nix
+++ b/nixos/modules/system/activation/top-level.nix
@@ -67,7 +67,7 @@ let
       cp ${config.system.build.bootStage2} $out/init
       substituteInPlace $out/init --subst-var-by systemConfig $out
 
-      ln -s ${config.system.build.etc}/etc $out/etc
+      ln -s ${config.system.build.etc-tmpfiles} $out/etc-tmpfiles
       ln -s ${config.system.path} $out/sw
       ln -s "$systemd" $out/systemd
 
diff --git a/nixos/modules/system/etc/etc-tmpfiles.sh b/nixos/modules/system/etc/etc-tmpfiles.sh
new file mode 100755
index 000000000000..a5d0f1b8a3ab
--- /dev/null
+++ b/nixos/modules/system/etc/etc-tmpfiles.sh
@@ -0,0 +1,18 @@
+#!/bin/sh
+
+new="$1"
+old="$2"
+
+if test -e "$old"; then
+  # skip anything that systemd can force creation of
+  grep '^.+ ' "$new" |
+  cut -d' ' -f2 |
+  grep -vFwf - "$old" |
+  # skip anything that's the same in the new version
+  grep -vFxf "$new" |
+  # delete everything else
+  cut -d' ' -f2 |
+  while read p; do echo r "$p"; done |
+  # ensure any nested path appears before any of its ancestors
+  sort -ur
+fi
diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 7d43ba07ca57..831661e4ac4f 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -8,21 +8,16 @@ let
 
   etc' = filter (f: f.enable) (attrValues config.environment.etc);
 
-  etc = pkgs.stdenvNoCC.mkDerivation {
-    name = "etc";
-
-    builder = ./make-etc.sh;
-
-    preferLocalBuild = true;
-    allowSubstitutes = false;
-
-    /* !!! Use toXML. */
-    sources = map (x: x.source) etc';
-    targets = map (x: x.target) etc';
-    modes = map (x: x.mode) etc';
-    users  = map (x: x.user) etc';
-    groups  = map (x: x.group) etc';
+  mktmpfile = x: rec {
+    name = if hasPrefix "/" x.target then x.target else "/" + x.target;
+    value = if x.mode == "symlink" || x.mode == "direct-symlink"
+      then "L+ /etc${name} - - - - ${x.source}"
+      else "C /etc${name} ${x.mode} ${x.user} ${x.group} - ${x.source}";
   };
+  parentDirs = seen:
+    let layer = genAttrs (remove "/" (map dirOf (attrNames seen))) (name: "d /etc${name}");
+    in if layer == {} then seen else parentDirs layer // seen;
+  etc-tmpfiles = pkgs.writeText "etc-tmpfiles" (concatStringsSep "\n" (attrValues (parentDirs (listToAttrs (map mktmpfile etc')))));
 
 in
 
@@ -109,7 +104,7 @@ in
             };
 
             user = mkOption {
-              default = "+${toString config.uid}";
+              default = toString config.uid;
               type = types.str;
               description = ''
                 User name of created file.
@@ -119,7 +114,7 @@ in
             };
 
             group = mkOption {
-              default = "+${toString config.gid}";
+              default = toString config.gid;
               type = types.str;
               description = ''
                 Group name of created file.
@@ -148,13 +143,27 @@ in
 
   config = {
 
-    system.build.etc = etc;
+    system.build.etc-tmpfiles = etc-tmpfiles;
 
     system.activationScripts.etc = stringAfter [ "users" "groups" ]
       ''
         # Set up the statically computed bits of /etc.
         echo "setting up /etc..."
-        ${pkgs.perl}/bin/perl -I${pkgs.perlPackages.FileSlurp}/lib/perl5/site_perl ${./setup-etc.pl} ${etc}/etc
+
+        # migrate previous style of symlink trees
+        if test -e /etc/.clean; then
+          tmpfile=$(mktemp /etc/.created.XXXXXX)
+          source ${./migrate-tmpfiles.sh} > $tmpfile
+          mv $tmpfile /etc/.created
+        fi
+
+        # remove old files from /etc
+        source ${./etc-tmpfiles.sh} ${etc-tmpfiles} /etc/.created |
+          SYSTEMD_LOG_LEVEL=debug ${config.systemd.package}/bin/systemd-tmpfiles --remove -
+
+        # finally, create new files in /etc
+        SYSTEMD_LOG_LEVEL=debug ${config.systemd.package}/bin/systemd-tmpfiles --create ${etc-tmpfiles}
+        ln -sf ${etc-tmpfiles} /etc/.created
       '';
 
   };
diff --git a/nixos/modules/system/etc/make-etc.sh b/nixos/modules/system/etc/make-etc.sh
deleted file mode 100644
index 1ca4c3046f0e..000000000000
--- a/nixos/modules/system/etc/make-etc.sh
+++ /dev/null
@@ -1,46 +0,0 @@
-source $stdenv/setup
-
-mkdir -p $out/etc
-
-set -f
-sources_=($sources)
-targets_=($targets)
-modes_=($modes)
-users_=($users)
-groups_=($groups)
-set +f
-
-for ((i = 0; i < ${#targets_[@]}; i++)); do
-    source="${sources_[$i]}"
-    target="${targets_[$i]}"
-
-    if [[ "$source" =~ '*' ]]; then
-
-        # If the source name contains '*', perform globbing.
-        mkdir -p $out/etc/$target
-        for fn in $source; do
-            ln -s "$fn" $out/etc/$target/
-        done
-
-    else
-        
-        mkdir -p $out/etc/$(dirname $target)
-        if ! [ -e $out/etc/$target ]; then
-            ln -s $source $out/etc/$target
-        else
-            echo "duplicate entry $target -> $source"
-            if test "$(readlink $out/etc/$target)" != "$source"; then
-                echo "mismatched duplicate entry $(readlink $out/etc/$target) <-> $source"
-                exit 1
-            fi
-        fi
-        
-        if test "${modes_[$i]}" != symlink; then
-            echo "${modes_[$i]}"  > $out/etc/$target.mode
-            echo "${users_[$i]}"  > $out/etc/$target.uid
-            echo "${groups_[$i]}" > $out/etc/$target.gid
-        fi
-        
-    fi
-done
-
diff --git a/nixos/modules/system/etc/migrate-tmpfiles.sh b/nixos/modules/system/etc/migrate-tmpfiles.sh
new file mode 100755
index 000000000000..06481fed06ec
--- /dev/null
+++ b/nixos/modules/system/etc/migrate-tmpfiles.sh
@@ -0,0 +1,33 @@
+#!/bin/sh
+
+{
+  # remove all symlinks into /etc/static
+  find /etc -lname '/etc/static/*' -printf '%P\n'
+
+  # previously-copied files are listed in /etc/.clean
+  cat /etc/.clean
+
+  # also remove the /etc/static symlink and /etc/.clean itself
+  echo static
+  echo .clean
+
+} | while read f; do
+  # generate almost the tmpfiles.d(5) format but with a type that doesn't
+  # exist so these entries can't match anything in newly-generated configs
+  prefix=.
+  while test "$f" != .; do
+    echo $prefix "/etc/$f"
+
+    # also remove parent directories of any previously-created files, although
+    # this will only actually happen if the directory is empty after removing
+    # previously-created things inside it
+    f="$(dirname "$f")"
+    # but mark these as directories so we won't try to delete them if the
+    # newly-generated config is going to create them again
+    prefix=d
+  done
+done | LC_COLLATE=C sort -uk2
+
+# if both .clean and .created exist, we have to clean up from both old and new
+# style configs at the same time
+cat /etc/.created 2>/dev/null || true
diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
deleted file mode 100644
index eed20065087f..000000000000
--- a/nixos/modules/system/etc/setup-etc.pl
+++ /dev/null
@@ -1,140 +0,0 @@
-use strict;
-use File::Find;
-use File::Copy;
-use File::Path;
-use File::Basename;
-use File::Slurp;
-
-my $etc = $ARGV[0] or die;
-my $static = "/etc/static";
-
-sub atomicSymlink {
-    my ($source, $target) = @_;
-    my $tmp = "$target.tmp";
-    unlink $tmp;
-    symlink $source, $tmp or return 0;
-    rename $tmp, $target or return 0;
-    return 1;
-}
-
-
-# Atomically update /etc/static to point at the etc files of the
-# current configuration.
-atomicSymlink $etc, $static or die;
-
-# Returns 1 if the argument points to the files in /etc/static.  That
-# means either argument is a symlink to a file in /etc/static or a
-# directory with all children being static.
-sub isStatic {
-    my $path = shift;
-
-    if (-l $path) {
-        my $target = readlink $path;
-        return substr($target, 0, length "/etc/static/") eq "/etc/static/";
-    }
-
-    if (-d $path) {
-        opendir DIR, "$path" or return 0;
-        my @names = readdir DIR or die;
-        closedir DIR;
-
-        foreach my $name (@names) {
-            next if $name eq "." || $name eq "..";
-            unless (isStatic("$path/$name")) {
-                return 0;
-            }
-        }
-        return 1;
-    }
-
-    return 0;
-}
-
-# Remove dangling symlinks that point to /etc/static.  These are
-# configuration files that existed in a previous configuration but not
-# in the current one.  For efficiency, don't look under /etc/nixos
-# (where all the NixOS sources live).
-sub cleanup {
-    if ($File::Find::name eq "/etc/nixos") {
-        $File::Find::prune = 1;
-        return;
-    }
-    if (-l $_) {
-        my $target = readlink $_;
-        if (substr($target, 0, length $static) eq $static) {
-            my $x = "/etc/static/" . substr($File::Find::name, length "/etc/");
-            unless (-l $x) {
-                print STDERR "removing obsolete symlink ‘$File::Find::name’...\n";
-                unlink "$_";
-            }
-        }
-    }
-}
-
-find(\&cleanup, "/etc");
-
-
-# Use /etc/.clean to keep track of copied files.
-my @oldCopied = read_file("/etc/.clean", chomp => 1, err_mode => 'quiet');
-open CLEAN, ">>/etc/.clean";
-
-
-# For every file in the etc tree, create a corresponding symlink in
-# /etc to /etc/static.  The indirection through /etc/static is to make
-# switching to a new configuration somewhat more atomic.
-my %created;
-my @copied;
-
-sub link {
-    my $fn = substr $File::Find::name, length($etc) + 1 or next;
-    my $target = "/etc/$fn";
-    File::Path::make_path(dirname $target);
-    $created{$fn} = 1;
-
-    # Rename doesn't work if target is directory.
-    if (-l $_ && -d $target) {
-        if (isStatic $target) {
-            rmtree $target or warn;
-        } else {
-            warn "$target directory contains user files. Symlinking may fail.";
-        }
-    }
-
-    if (-e "$_.mode") {
-        my $mode = read_file("$_.mode"); chomp $mode;
-        if ($mode eq "direct-symlink") {
-            atomicSymlink readlink("$static/$fn"), $target or warn;
-        } else {
-            my $uid = read_file("$_.uid"); chomp $uid;
-            my $gid = read_file("$_.gid"); chomp $gid;
-            copy "$static/$fn", "$target.tmp" or warn;
-            $uid = getpwnam $uid unless $uid =~ /^\+/;
-            $gid = getgrnam $gid unless $gid =~ /^\+/;
-            chown int($uid), int($gid), "$target.tmp" or warn;
-            chmod oct($mode), "$target.tmp" or warn;
-            rename "$target.tmp", $target or warn;
-        }
-        push @copied, $fn;
-        print CLEAN "$fn\n";
-    } elsif (-l "$_") {
-        atomicSymlink "$static/$fn", $target or warn;
-    }
-}
-
-find(\&link, $etc);
-
-
-# Delete files that were copied in a previous version but not in the
-# current.
-foreach my $fn (@oldCopied) {
-    if (!defined $created{$fn}) {
-        $fn = "/etc/$fn";
-        print STDERR "removing obsolete file ‘$fn’...\n";
-        unlink "$fn";
-    }
-}
-
-
-# Rewrite /etc/.clean.
-close CLEAN;
-write_file("/etc/.clean", map { "$_\n" } @copied);
