From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rename mutableUsers to onlyDeclarative,
Date: Sat, 23 Jul 2016 16:55:07 +0000
Message-ID: <17210.patch.737a36b50177@nixpkgs.nixlore.dev>
In-Reply-To: <17210@nixpkgs.nixlore.dev>
References: <17210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17210/commits/737a36b5017744db9af06073dd1bffe6d6d0e755
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and reverse the relevant trues and falses
---
 nixos/doc/manual/configuration/user-mgmt.xml  |  6 ++--
 nixos/doc/manual/release-notes/rl-1609.xml    |  3 ++
 nixos/modules/config/update-users-groups.pl   | 10 +++----
 nixos/modules/config/users-groups.nix         | 28 +++++++++----------
 .../modules/installer/tools/nixos-install.sh  |  2 +-
 nixos/modules/programs/shadow.nix             |  4 +--
 6 files changed, 28 insertions(+), 25 deletions(-)

diff --git a/nixos/doc/manual/configuration/user-mgmt.xml b/nixos/doc/manual/configuration/user-mgmt.xml
index 829e5b9ea842..b66f4ed9f5d0 100644
--- a/nixos/doc/manual/configuration/user-mgmt.xml
+++ b/nixos/doc/manual/configuration/user-mgmt.xml
@@ -32,7 +32,7 @@ a password. However, you can use the <command>passwd</command> program
 to set a password, which is retained across invocations of
 <command>nixos-rebuild</command>.</para>
 
-<para>If you set users.mutableUsers to false, then the contents of /etc/passwd
+<para>If you set users.onlyDeclarative to true, then the contents of /etc/passwd
 and /etc/group will be congruent to your NixOS configuration. For instance,
 if you remove a user from users.extraUsers and run nixos-rebuild, the user
 account will cease to exist. Also, imperative commands for managing users
@@ -65,8 +65,8 @@ account named <literal>alice</literal>:
 <screen>
 # useradd -m alice</screen>
 
-To make all nix tools available to this new user use `su - USER` which 
-opens a login shell (==shell that loads the profile) for given user. 
+To make all nix tools available to this new user use `su - USER` which
+opens a login shell (==shell that loads the profile) for given user.
 This will create the ~/.nix-defexpr symlink. So run:
 
 <screen>
diff --git a/nixos/doc/manual/release-notes/rl-1609.xml b/nixos/doc/manual/release-notes/rl-1609.xml
index be175a54c232..33b1cc2c9568 100644
--- a/nixos/doc/manual/release-notes/rl-1609.xml
+++ b/nixos/doc/manual/release-notes/rl-1609.xml
@@ -39,6 +39,9 @@ following incompatible changes:</para>
     <command>start</command>, <command>stop</command>,
     <command>restart</command>, <command>status</command>.</para>
   </listitem>
+  <listitem>
+    <para>mutableUsers has been renamed to onlyDeclarative, and consequently the default has gone from true to false</para>
+  </listitem>
 </itemizedlist>
 
 
diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 967f427374b1..e6ff32482f1f 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -107,7 +107,7 @@ foreach my $g (@{$spec->{groups}}) {
             $g->{gid} = $existing->{gid};
         }
         $g->{password} = $existing->{password}; # do we want this?
-        if ($spec->{mutableUsers}) {
+        if (!$spec->{onlyDeclarative}) {
             # Merge in non-declarative group members.
             foreach my $uname (split /,/, $existing->{members} // "") {
                 $members{$uname} = 1 if !defined $declUsers{$uname};
@@ -129,7 +129,7 @@ write_file($declGroupsFile, { binmode => ':utf8' }, join(" ", sort(keys %groupsO
 foreach my $name (keys %groupsCur) {
     my $g = $groupsCur{$name};
     next if defined $groupsOut{$name};
-    if (!$spec->{mutableUsers} || defined $declGroups{$name}) {
+    if ($spec->{onlyDeclarative} || defined $declGroups{$name}) {
         print STDERR "removing group ‘$name’\n";
     } else {
         $groupsOut{$name} = $g;
@@ -204,7 +204,7 @@ write_file($declUsersFile, { binmode => ':utf8' }, join(" ", sort(keys %usersOut
 foreach my $name (keys %usersCur) {
     my $u = $usersCur{$name};
     next if defined $usersOut{$name};
-    if (!$spec->{mutableUsers} || defined $declUsers{$name}) {
+    if ($spec->{onlyDeclarative} || defined $declUsers{$name}) {
         print STDERR "removing user ‘$name’\n";
     } else {
         $usersOut{$name} = $u;
@@ -228,8 +228,8 @@ foreach my $line (-f "/etc/shadow" ? read_file("/etc/shadow") : ()) {
     my ($name, $hashedPassword, @rest) = split(':', $line, -9);
     my $u = $usersOut{$name};;
     next if !defined $u;
-    $hashedPassword = "!" if !$spec->{mutableUsers};
-    $hashedPassword = $u->{hashedPassword} if defined $u->{hashedPassword} && !$spec->{mutableUsers}; # FIXME
+    $hashedPassword = "!" if $spec->{onlyDeclarative};
+    $hashedPassword = $u->{hashedPassword} if defined $u->{hashedPassword} && $spec->{onlyDeclarative}; # FIXME
     push @shadowNew, join(":", $name, $hashedPassword, @rest) . "\n";
     $shadowSeen{$name} = 1;
 }
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index d92deb85d2a5..90b5afff03ef 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -15,11 +15,11 @@ let
     <option>password</option> overrides <option>passwordFile</option>.
     If none of these three options are set, no password is assigned to
     the user, and the user will not be able to do password logins.
-    If the option <option>users.mutableUsers</option> is true, the
+    If the option <option>users.onlyDeclarative</option> is false, the
     password defined in one of the three options will only be set when
     the user is created for the first time. After that, you are free to
     change the password with the ordinary user management commands. If
-    <option>users.mutableUsers</option> is false, you cannot change
+    <option>users.onlyDeclarative</option> is true, you cannot change
     user passwords, they will always be set according to the password
     options.
   '';
@@ -220,7 +220,7 @@ let
         description = ''
           Specifies the initial hashed password for the user, i.e. the
           hashed password assigned if the user does not already
-          exist. If <option>users.mutableUsers</option> is true, the
+          exist. If <option>users.onlyDeclarative</option> is false, the
           password can be changed subsequently using the
           <command>passwd</command> command. Otherwise, it's
           equivalent to setting the <option>hashedPassword</option> option.
@@ -235,7 +235,7 @@ let
         description = ''
           Specifies the initial password for the user, i.e. the
           password assigned if the user does not already exist. If
-          <option>users.mutableUsers</option> is true, the password
+          <option>users.onlyDeclarative</option> is false, the password
           can be changed subsequently using the
           <command>passwd</command> command. Otherwise, it's
           equivalent to setting the <option>password</option>
@@ -259,12 +259,12 @@ let
           useDefaultShell = mkDefault true;
           isSystemUser = mkDefault false;
         })
-        # If !mutableUsers, setting ‘initialPassword’ is equivalent to
+        # If onlyDeclarative, setting ‘initialPassword’ is equivalent to
         # setting ‘password’ (and similarly for hashed passwords).
-        (mkIf (!cfg.mutableUsers && config.initialPassword != null) {
+        (mkIf (cfg.onlyDeclarative && config.initialPassword != null) {
           password = mkDefault config.initialPassword;
         })
-        (mkIf (!cfg.mutableUsers && config.initialHashedPassword != null) {
+        (mkIf (cfg.onlyDeclarative && config.initialHashedPassword != null) {
           hashedPassword = mkDefault config.initialHashedPassword;
         })
       ];
@@ -365,7 +365,7 @@ let
   gidsAreUnique = idsAreUnique (filterAttrs (n: g: g.gid != null) cfg.groups) "gid";
 
   spec = pkgs.writeText "users-groups.json" (builtins.toJSON {
-    inherit (cfg) mutableUsers;
+    inherit (cfg) onlyDeclarative;
     users = mapAttrsToList (_: u:
       { inherit (u)
           name uid group description home createHome isSystemUser
@@ -393,11 +393,11 @@ in {
 
   options = {
 
-    users.mutableUsers = mkOption {
+    users.onlyDeclarative = mkOption {
       type = types.bool;
-      default = true;
+      default = false;
       description = ''
-        If set to <literal>true</literal>, you are free to add new users and groups to the system
+        If set to <literal>false</literal>, you are free to add new users and groups to the system
         with the ordinary <literal>useradd</literal> and
         <literal>groupadd</literal> commands. On system activation, the
         existing contents of the <literal>/etc/passwd</literal> and
@@ -409,7 +409,7 @@ in {
         will not be changed.
 
         <warning><para>
-        If set to <literal>false</literal>, the contents of the user and
+        If set to <literal>true</literal>, the contents of the user and
         group files will simply be replaced on system activation. This also
         holds for the user passwords; all changed
         passwords will be reset according to the
@@ -540,12 +540,12 @@ in {
       { assertion = !cfg.enforceIdUniqueness || (uidsAreUnique && gidsAreUnique);
         message = "UIDs and GIDs must be unique!";
       }
-      { # If mutableUsers is false, to prevent users creating a
+      { # If onlyDeclarative is true, to prevent users creating a
         # configuration that locks them out of the system, ensure that
         # there is at least one "privileged" account that has a
         # password or an SSH authorized key. Privileged accounts are
         # root and users in the wheel group.
-        assertion = !cfg.mutableUsers ->
+        assertion = cfg.onlyDeclarative ->
           any id (mapAttrsToList (name: cfg:
             (name == "root"
              || cfg.group == "wheel"
diff --git a/nixos/modules/installer/tools/nixos-install.sh b/nixos/modules/installer/tools/nixos-install.sh
index 7962be137875..ea64741615dc 100644
--- a/nixos/modules/installer/tools/nixos-install.sh
+++ b/nixos/modules/installer/tools/nixos-install.sh
@@ -253,7 +253,7 @@ chroot $mountPoint /nix/var/nix/profiles/system/activate
 
 
 # Ask the user to set a root password.
-if [ "$(chroot $mountPoint /run/current-system/sw/bin/sh -l -c "nix-instantiate --eval '<nixpkgs/nixos>' -A config.users.mutableUsers")" = true ] && [ -t 0 ] ; then
+if [ "$(chroot $mountPoint /run/current-system/sw/bin/sh -l -c "nix-instantiate --eval '<nixpkgs/nixos>' -A config.users.onlyDeclarative")" = false ] && [ -t 0 ] ; then
     echo "setting root password..."
     chroot $mountPoint /var/setuid-wrappers/passwd
 fi
diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 6398509357a6..2ff4462e6c64 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -60,7 +60,7 @@ in
   config = {
 
     environment.systemPackages =
-      lib.optional config.users.mutableUsers pkgs.shadow ++
+      lib.optional config.users.onlyDeclarative pkgs.shadow ++
       lib.optional (types.shellPackage.check config.users.defaultUserShell)
         config.users.defaultUserShell;
 
@@ -103,7 +103,7 @@ in
       };
 
     security.setuidPrograms = [ "su" "chfn" ]
-      ++ lib.optionals config.users.mutableUsers
+      ++ lib.optionals config.users.onlyDeclarative
       [ "passwd" "sg" "newgrp"
         "newuidmap" "newgidmap" # new in shadow 4.2.x
       ];
