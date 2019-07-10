From: "Jamey Sharp" <jamey@minilop.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/users-groups: split users snippet around etc
Date: Wed, 10 Jul 2019 17:48:33 +0000
Message-ID: <64594.patch.7ebf16cffe62@nixpkgs.nixlore.dev>
In-Reply-To: <64594@nixpkgs.nixlore.dev>
References: <64594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64594/commits/7ebf16cffe627094e95dc2c5a5813472c2334282
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to create /etc/passwd and /etc/group via environment.etc, the
"etc" snippet becomes a dependency of "users", which is the snippet that
other snippets depend on. But when "users" creates those files instead,
"etc" needs to depend on "users".

This patch splits "users" into two snippets:

- users-before-etc does everything users currently does, and etc depends
  on it.
- users is now an empty snippet which exists only to support ordering
  constraints for other snippets. It depends on etc.

This resolves the potential circular dependency.
---
 nixos/modules/config/users-groups.nix | 6 +++++-
 nixos/modules/system/etc/etc.nix      | 2 +-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 7c72bffff6f6..a4abcb090250 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -519,7 +519,7 @@ in {
       render.gid = ids.gids.render;
     };
 
-    system.activationScripts.users = stringAfter [ "stdio" ]
+    system.activationScripts.users-before-etc =
       ''
         install -m 0700 -d /root
         install -m 0755 -d /home
@@ -530,6 +530,10 @@ in {
           ${./update-users-groups.pl} ${spec}
       '';
 
+    # allow either "users-before-etc" or "etc" to create passwd/group; either
+    # way, "users" just exists to be a target for later snippets to depend on.
+    system.activationScripts.users = stringAfter [ "etc" ] "";
+
     # for backwards compatibility
     system.activationScripts.groups = stringAfter [ "users" ] "";
 
diff --git a/nixos/modules/system/etc/etc.nix b/nixos/modules/system/etc/etc.nix
index 57ade2880962..36692c9653a0 100644
--- a/nixos/modules/system/etc/etc.nix
+++ b/nixos/modules/system/etc/etc.nix
@@ -150,7 +150,7 @@ in
 
     system.build.etc = etc;
 
-    system.activationScripts.etc = stringAfter [ "users" "groups" ]
+    system.activationScripts.etc = stringAfter [ "users-before-etc" ]
       ''
         # Set up the statically computed bits of /etc.
         echo "setting up /etc..."
