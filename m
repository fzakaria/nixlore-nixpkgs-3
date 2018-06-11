From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] add user.<user>.initialHomeContents option
Date: Mon, 11 Jun 2018 19:33:36 +0000
Message-ID: <41858.patch.7488d5be2256@nixpkgs.nixlore.dev>
In-Reply-To: <41858@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858/commits/7488d5be2256473f65e78e978362bac31bbb7858
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/update-users-groups.pl | 10 +++++++++-
 nixos/modules/config/users-groups.nix       | 17 ++++++++++++++++-
 2 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index ef5e6346f02e..7260ccd4fc23 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -213,7 +213,15 @@ foreach my $u (@{$spec->{users}}) {
 
     # Create a home directory.
     if ($u->{createHome}) {
-        make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home};
+        my $new_home = 0;
+        if ( !-e $u->{home} ) {
+            make_path($u->{home}, { mode => 0700 });
+            $new_home = 1;
+        }
+        if (defined $new_home && $u->{initialHomeContents}) {
+            system("cp --recursive --preserve=mode --no-preserve=owner $u->{initialHomeContents}/. $u->{home}");
+            system("chown -R $u->{uid}, $u->{gid}, $u->{home}");
+        }
         chown $u->{uid}, $u->{gid}, $u->{home};
     }
 
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 621ca36fb6b8..e1a9fc40d263 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -171,6 +171,20 @@ let
         '';
       };
 
+      initialHomeContents = mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        description = ''
+          Specifies the directory that represents the contents of a newly
+          created home directory. The contents of this directory is copied
+          to the home directory when the home directory is being created.
+          This represents the behavior of
+          <filename>/etc/skel</filename>.
+          This option only applies when <option>createHome</option>
+          is enabled.
+        '';
+      };
+
       useDefaultShell = mkOption {
         type = types.bool;
         default = false;
@@ -383,7 +397,8 @@ let
     inherit (cfg) mutableUsers;
     users = mapAttrsToList (_: u:
       { inherit (u)
-          name uid group description home createHome isSystemUser
+          name uid group description isSystemUser
+          home createHome initialHomeContents
           password passwordFile hashedPassword
           initialPassword initialHashedPassword;
         shell = utils.toShellPath u.shell;
