From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/users-groups: new users.enforceStaticIds asserts
Date: Wed, 10 Jul 2019 17:48:38 +0000
Message-ID: <64594.patch.0cb6e30db4b0@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594/commits/0cb6e30db4b0558aac73700d19ccc4a8c4802cb9
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per review comments from @arcnmx and @Infinisil on #64594, don't use
auto-detection to determine whether to prebuild /etc/passwd and
/etc/group.

Instead offer a new config option, by analogy with
users.enforceIdUniqueness: users.enforceStaticIds provides an assertion
that all users and groups have an ID statically assigned.

If this option is turned on and the assertions pass, _and_
users.mutableUsers is turned off, then /etc/passwd and /etc/group will
be generated at configuration build time instead of activation time.

This allows admins to declare their intent and get a build failure if
that intent is violated.

Adding a configuration option also provided a natural place to document
this feature (thanks again to @arcnmx for pointing that out) so this
commit adds some documentation accordingly.

I didn't want to rebase this PR but I've tested this commit both as-is
and after a merge from current git master, by instantiating a minimal
configuration.nix with several variations on:

    boot.isContainer = true;
    users.mutableUsers = false;
    users.enforceStaticIds = true;
    users.users.root.initialHashedPassword = "";

On this commit, the new assertions fire unless this option is also set:

    services.nscd.enable = false;

Since #64268 has been merged to master, after merging master onto this
branch, that option is no longer necessary.
---
 nixos/modules/config/users-groups.nix | 35 +++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index f5aa37852069..5c10a92b9946 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -357,11 +357,10 @@ let
   # format a list of lists into the colon-separated lines of /etc/passwd and similar
   mkDatabase = concatMapStrings (entry: concatMapStringsSep ":" toString entry + "\n");
 
-  accountsAreDeterministic = !cfg.mutableUsers &&
-    # assigning IDs based on unused ones would lead to those IDs changing
-    # whenever other config options turn preassigned IDs on or off
-    all (u: u.uid != null) (attrValues cfg.users) &&
-    all (g: g.gid != null) (attrValues cfg.groups);
+  accountsAreDeterministic = !cfg.mutableUsers && cfg.enforceStaticIds;
+
+  nonStaticUsers = concatMap (u: optional (u.uid == null) u.name) (attrValues cfg.users);
+  nonStaticGroups = concatMap (g: optional (g.gid == null) g.name) (attrValues cfg.groups);
 
   # If accountsAreDeterministic, then IDs are all integers, not null, so we can
   # sort by ID instead of by name.
@@ -449,6 +448,26 @@ in {
       '';
     };
 
+    users.enforceStaticIds = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to require that every user and group has a statically assigned
+        uid/gid.
+
+        If you want the <literal>/etc/passwd</literal> and
+        <literal>/etc/group</literal> files to be computed at build-time and
+        symlinked from the Nix store into <literal>/etc</literal>, then set
+        this option to <literal>true</literal> and
+        <literal>users.mutableUsers</literal> to <literal>false</literal>.
+
+        If this option is set to <literal>false</literal>, then the uid/gid
+        options in <literal>users.users</literal> and
+        <literal>users.groups</literal> may be <literal>null</literal>, which
+        causes those IDs to be assigned when the configuration is activated.
+      '';
+    };
+
     users.enforceIdUniqueness = mkOption {
       type = types.bool;
       default = true;
@@ -668,6 +687,12 @@ in {
     environment.profiles = [ "/etc/profiles/per-user/$USER" ];
 
     assertions = [
+      { assertion = cfg.enforceStaticIds -> nonStaticUsers == [];
+        message = "These users need to have UIDs assigned: ${concatStringsSep " " nonStaticUsers}";
+      }
+      { assertion = cfg.enforceStaticIds -> nonStaticGroups == [];
+        message = "These groups need to have GIDs assigned: ${concatStringsSep " " nonStaticGroups}";
+      }
       { assertion = !cfg.enforceIdUniqueness || (uidsAreUnique && gidsAreUnique);
         message = "UIDs and GIDs must be unique!";
       }
