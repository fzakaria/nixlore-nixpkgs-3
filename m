From: "danielfrankcom" <danielfrankcom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/config: add user configuration homeMode option
Date: Sun, 21 Apr 2019 21:55:13 +0000
Message-ID: <59988.patch.36138b40ad04@nixpkgs.nixlore.dev>
In-Reply-To: <59988@nixpkgs.nixlore.dev>
References: <59988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59988/commits/36138b40ad046dd7fe7317b3c93299a8f81e8db0
X-GitHub-Login: danielfrankcom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was previously no way to set the permissions on home directories created by the createHome option.
---
 nixos/modules/config/update-users-groups.pl |  3 ++-
 nixos/modules/config/users-groups.nix       | 14 ++++++++++++--
 2 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index ef5e6346f02e..fa3c445e3c71 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -213,8 +213,9 @@ foreach my $u (@{$spec->{users}}) {
 
     # Create a home directory.
     if ($u->{createHome}) {
-        make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home};
+        make_path($u->{home}) if ! -e $u->{home};
         chown $u->{uid}, $u->{gid}, $u->{home};
+        chmod oct($u->{homeMode}), $u->{home};
     }
 
     if (defined $u->{passwordFile}) {
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index c3f228c9bcc4..c200470e0f9a 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -171,6 +171,16 @@ let
         '';
       };
 
+      homeMode = mkOption {
+        type = types.string;
+        default = "0700";
+        description = ''
+          The permissions to use for the home directory. If the
+          <option>users.createHome</option> option is true, then any existing
+          permissions on the home directory will be overwritten.
+        '';
+      };
+
       useDefaultShell = mkOption {
         type = types.bool;
         default = false;
@@ -383,8 +393,8 @@ let
     inherit (cfg) mutableUsers;
     users = mapAttrsToList (_: u:
       { inherit (u)
-          name uid group description home createHome isSystemUser
-          password passwordFile hashedPassword
+          name uid group description home createHome homeMode
+          isSystemUser password passwordFile hashedPassword
           initialPassword initialHashedPassword;
         shell = utils.toShellPath u.shell;
       }) cfg.users;
