From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/users-groups: create homedirs in users snippet
Date: Wed, 10 Jul 2019 17:48:34 +0000
Message-ID: <64594.patch.8a385011bf06@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594/commits/8a385011bf068a124d00942b01a67689893d3411
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a subsequent commit I'll eliminate update-users-groups in the case
where the contents of /etc/passwd and /etc/group can be precomputed at
build time. But that requires that either there are no createHome users
or that creating homedirs is done by something other than that script.
So in this commit I've implemented the latter approach.

Tested by instantiating a minimal configuration.nix with:

    boot.isContainer = true;
    services.mingetty.autologinUser = "root";

both with and without a `isNormalUser = true` user.

Without any createHome users, the "users" snippet is empty so it does
not show up in the activation script and /home does not get created.

With a normal user (which implies createHome), the "users" snippet
appears in the activation script, and in a container which did not
previously contain /home, the snippet successfully creates /home and the
user's homedir under it. After changing the mode and ownership of the
user's homedir, re-running the activation script preserves the new mode
but resets the ownership, which is consistent with the perl version.
---
 nixos/modules/config/update-users-groups.pl |  6 ------
 nixos/modules/config/users-groups.nix       | 16 +++++++++++-----
 2 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/config/update-users-groups.pl b/nixos/modules/config/update-users-groups.pl
index ef5e6346f02e..05e954b6c35f 100644
--- a/nixos/modules/config/update-users-groups.pl
+++ b/nixos/modules/config/update-users-groups.pl
@@ -211,12 +211,6 @@ foreach my $u (@{$spec->{users}}) {
         }
     }
 
-    # Create a home directory.
-    if ($u->{createHome}) {
-        make_path($u->{home}, { mode => 0700 }) if ! -e $u->{home};
-        chown $u->{uid}, $u->{gid}, $u->{home};
-    }
-
     if (defined $u->{passwordFile}) {
         if (-e $u->{passwordFile}) {
             $u->{hashedPassword} = read_file($u->{passwordFile});
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index a4abcb090250..9f74fab4bfac 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -374,7 +374,7 @@ let
     inherit (cfg) mutableUsers;
     users = mapAttrsToList (_: u:
       { inherit (u)
-          name uid group description home createHome isSystemUser
+          name uid group description home isSystemUser
           password passwordFile hashedPassword
           initialPassword initialHashedPassword;
         shell = utils.toShellPath u.shell;
@@ -522,7 +522,6 @@ in {
     system.activationScripts.users-before-etc =
       ''
         install -m 0700 -d /root
-        install -m 0755 -d /home
 
         ${pkgs.perl}/bin/perl -w \
           -I${pkgs.perlPackages.FileSlurp}/${pkgs.perl.libPrefix} \
@@ -530,9 +529,16 @@ in {
           ${./update-users-groups.pl} ${spec}
       '';
 
-    # allow either "users-before-etc" or "etc" to create passwd/group; either
-    # way, "users" just exists to be a target for later snippets to depend on.
-    system.activationScripts.users = stringAfter [ "etc" ] "";
+    # Allow either "users-before-etc" or "etc" to create passwd/group; either
+    # way, "users" is late enough to create home directories. Note: in case the
+    # specified group doesn't exist, let chown look up what primary group the
+    # user actually got assigned.
+    system.activationScripts.users = stringAfter [ "etc" ] (
+      concatMapStrings (u: optionalString u.createHome ''
+        test -d ${u.home} || install -m 0700 -d ${u.home}
+        chown ${u.name}: ${u.home}
+      '') (attrValues cfg.users)
+    );
 
     # for backwards compatibility
     system.activationScripts.groups = stringAfter [ "users" ] "";
