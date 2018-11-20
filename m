From: "Craig Younkins" <cyounkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update-users-groups.pl: create intermediate home directories as 0755
Date: Tue, 20 Nov 2018 20:41:17 +0000
Message-ID: <50857.patch.b1d575de6b08@nixpkgs.nixlore.dev>
In-Reply-To: <50857@nixpkgs.nixlore.dev>
References: <50857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50857/commits/b1d575de6b08720d7ba7e7cdcffc925443927be8
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/update-users-groups.pl | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index ef5e6346f02e..d157aa8d872f 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -1,5 +1,6 @@
 use strict;
 use File::Path qw(make_path);
+use File::Spec::Functions qw(canonpath catdir splitdir);
 use File::Slurp;
 use JSON;
 
@@ -75,6 +76,11 @@ sub allocUid {
 # Read the declared users/groups.
 my $spec = decode_json(read_file($ARGV[0]));
 
+# Canonicalize home directories
+foreach my $u (@{$spec->{users}}) {
+    $u->{home} = canonpath($u->{home}) if defined $u->{home};
+}
+
 # Don't allocate UIDs/GIDs that are manually assigned.
 foreach my $g (@{$spec->{groups}}) {
     $gidsUsed{$g->{gid}} = 1 if defined $g->{gid};
@@ -213,7 +219,11 @@ foreach my $u (@{$spec->{users}}) {
 
     # Create a home directory.
     if ($u->{createHome}) {
-        make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home};
+        if (! -e $u->{home}) {
+             my @dirs = splitdir($u->{home});
+             make_path(catdir(@dirs[0..$#dirs - 1]), { mode => 0755 });
+             make_path($u->{home}, { mode => 0700 });
+        }
         chown $u->{uid}, $u->{gid}, $u->{home};
     }
 
