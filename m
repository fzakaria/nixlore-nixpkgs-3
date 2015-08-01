From: "Robert Klotzner" <robert.klotzner@gmx.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Provide users.initialHomeSetup option
Date: Sat, 01 Aug 2015 08:48:00 +0000
Message-ID: <9073.patch.272146f3cf21@nixpkgs.nixlore.dev>
In-Reply-To: <9073@nixpkgs.nixlore.dev>
References: <9073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9073/commits/272146f3cf215670bb59bccaed09dd51cbbf498f
X-GitHub-Login: eskimor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide a new option which allows the user to fill a user's home
directory with initial content.
---
 nixos/doc/manual/release-notes/rl-1509.xml  | 12 ++++++++++
 nixos/modules/config/update-users-groups.pl | 26 ++++++++++++++++++---
 nixos/modules/config/users-groups.nix       | 26 ++++++++++++++++++++-
 3 files changed, 60 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1509.xml b/nixos/doc/manual/release-notes/rl-1509.xml
index d7d3d1a7fb13..65132c96f4e0 100644
--- a/nixos/doc/manual/release-notes/rl-1509.xml
+++ b/nixos/doc/manual/release-notes/rl-1509.xml
@@ -32,6 +32,18 @@
         <literal>services.openssh.moduliFile</literal> option.
       </para>
     </listitem>
+    <listitem>
+      <para>
+        Support for declarative user management has been improved. It
+        is now possible by means of the new option
+        <literal>users.initialHomeSetup</literal> to setup home directory
+        contents for newly created users in addition to just creating them.
+        This way you can provide basic dot files in the user's home directory
+        or even clone your home git repository from a server!
+
+        Set up the configuration, run nixos-install, log in and have everything ready.
+      </para>
+    </listitem>
   </itemizedlist>
 
 </para>
diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index de73de91629b..2783605db708 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -1,5 +1,6 @@
 use strict;
-use File::Path qw(make_path);
+use File::Copy qw(move);
+use File::Path qw(make_path remove_tree);
 use File::Slurp;
 use JSON;
 
@@ -46,6 +47,7 @@ sub allocUid {
 
 # Read the declared users/groups.
 my $spec = decode_json(read_file($ARGV[0]));
+my $setupHomeScript = $ARGV[1];
 
 # Don't allocate UIDs/GIDs that are already in use.
 foreach my $g (@{$spec->{groups}}) {
@@ -146,8 +148,11 @@ system("nscd --invalidate group");
 
 # Generate a new /etc/passwd containing the declared users.
 my %usersOut;
+
 foreach my $u (@{$spec->{users}}) {
     my $name = $u->{name};
+    # Work in staging home to be atomic:
+    my $stagingHome = $u->{home} . ".nixos-staging-deleteme";
 
     # Resolve the gid of the user.
     if ($u->{group} =~ /^[0-9]$/) {
@@ -178,8 +183,23 @@ foreach my $u (@{$spec->{users}}) {
 
     # Create a home directory.
     if ($u->{createHome} && ! -e $u->{home}) {
-        make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home};
-        chown $u->{uid}, $u->{gid}, $u->{home};
+        if (-e ${stagingHome}) {
+            remove_tree(${stagingHome});
+        }
+        make_path(${stagingHome}, { mode => 0700 });
+        if (${setupHomeScript}) {
+            if (system(${setupHomeScript}, ${stagingHome}, $u->{name}) == 0
+                && system("chown", "-R", $u->{uid} . ":" . $u->{gid}, ${stagingHome}) == 0) {
+               move(${stagingHome}, $u->{home}) if ! -e $u->{home};
+            }
+            else {
+                # Let's be tidy:
+                remove_tree(${stagingHome});
+            }
+        }
+        else {
+            move(${stagingHome}, $u->{home});
+        }
     }
 
     if (defined $u->{passwordFile}) {
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 478f433b431c..f0462c0f3778 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -446,6 +446,30 @@ in {
       options = [ groupOpts ];
     };
 
+
+    users.initialHomeSetup = mkOption {
+      type = types.string;
+      default = "";
+      description = ''
+        The specified script will be called when the home directory of the user
+        gets created. It will not be called if the directory already exists.
+
+        The script gets passed two arguments, the first one is the user's
+        staging home directory, the second one is the user's name. The staging
+        directory will be renamed to the user's home directory when the
+        "initialHomeSetup" script succeeds. Your script should operate in the
+        passed staging directory and not in the actual user's home directory,
+        which does not even exist when the script is run.
+
+        After your script is run, owner and group of all files in the staging
+        directory will be set to the values specified in the NixOS
+        configuration.
+
+        Operating with a staging home directory ensures that the home directory
+        is either set up completely or not at all.
+        '';
+    };
+
     # FIXME: obsolete - will remove.
     security.initialRootPassword = mkOption {
       type = types.str;
@@ -506,7 +530,7 @@ in {
         ${pkgs.perl}/bin/perl -w \
           -I${pkgs.perlPackages.FileSlurp}/lib/perl5/site_perl \
           -I${pkgs.perlPackages.JSON}/lib/perl5/site_perl \
-          ${./update-users-groups.pl} ${spec}
+          ${./update-users-groups.pl} ${spec} ${config.users.initialHomeSetup}
       '';
 
     # for backwards compatibility
