From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] users-groups: add environment.skel option
Date: Tue, 28 Jan 2020 00:58:00 +0000
Message-ID: <78648.patch.a2058f5632f4@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648/commits/a2058f5632f4ecde71eed0266266d4d7789ee56c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/update-users-groups.pl | 11 ++++++++++-
 nixos/modules/config/users-groups.nix       | 13 ++++++++++++-
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index 15e448b787aa..42acb39ab9ca 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -213,7 +213,16 @@ foreach my $u (@{$spec->{users}}) {
 
     # Create a home directory.
     if ($u->{createHome}) {
-        make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home};
+        my $new_home = 0;
+        if ( !-e $u->{home} ) {
+            make_path($u->{home}, { mode => 0700 });
+            $new_home = 1;
+        }
+        if (defined $new_home && $spec->{skel} && -e $spec->{skel} && $u->{copySkel}) {
+            system("cp --dereference --recursive --preserve=mode --no-preserve=owner $spec->{skel}/. $u->{home}");
+            system("chmod +w -R $u->{home}");
+            system("chown -R $u->{uid}:$u->{gid} $u->{home}");
+        }
         chown $u->{uid}, $u->{gid}, $u->{home};
     }
 
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 141e43fec39b..636a8eb716bb 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -171,6 +171,15 @@ let
         '';
       };
 
+      copySkel = mkOption {
+        type = types.bool;
+        default = config.createHome;
+        description = ''
+          If this is true, createHome is true, and environment.etc.skel is set, the skel directory's contents
+          will be copied into the home directory when it is first created.
+        '';
+      };
+
       useDefaultShell = mkOption {
         type = types.bool;
         default = false;
@@ -383,7 +392,8 @@ let
     inherit (cfg) mutableUsers;
     users = mapAttrsToList (_: u:
       { inherit (u)
-          name uid group description home createHome isSystemUser
+          name uid group description isSystemUser
+          home createHome copySkel
           password passwordFile hashedPassword
           initialPassword initialHashedPassword;
         shell = utils.toShellPath u.shell;
@@ -394,6 +404,7 @@ let
           filterAttrs (n: u: elem g.name u.extraGroups) cfg.users
         ));
       }) cfg.groups;
+    skel = "${config.system.build.etc}/etc/skel";
   });
 
   systemShells =
