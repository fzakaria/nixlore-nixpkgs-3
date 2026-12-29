From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/userborn: warn about mutable users outside of /etc
Date: Tue, 29 Dec 2026 11:41:00 +0000
Message-ID: <608893.patch.79ab6dc54557@nixpkgs.nixlore.dev>
In-Reply-To: <608893@nixpkgs.nixlore.dev>
References: <608893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608893/commits/79ab6dc545579118f4a17fc7ea742e27d34562f4
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passwd replaces the /etc/shadow symlink, so the new password gets lost, and
the shadow tools refuse to open symlinks.
---
 nixos/modules/services/system/userborn.nix    | 12 ++++++++++++
 nixos/tests/userborn-immutable-etc.nix        |  1 +
 nixos/tests/userborn-subids-immutable-etc.nix |  1 +
 nixos/tests/userborn-subids-mutable-etc.nix   |  1 +
 4 files changed, 15 insertions(+)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index ed9413f02ca9..705a4b0db405 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -127,6 +127,10 @@ in
 
         The subid files are an exception: `newuidmap` rejects symlinks, so
         they are bind-mounted into `/etc` instead of being symlinked.
+
+        Tools like `passwd` and `useradd` do not support symlinked password
+        files, so if this is not `/etc`, declare all users and passwords in your
+        configuration and set [](#opt-users.mutableUsers) to `false`.
       '';
     };
 
@@ -167,6 +171,14 @@ in
       }
     ];
 
+    warnings = lib.optional (filesOutsideEtc && userCfg.mutableUsers) ''
+      `users.mutableUsers` is enabled, but the password files in /etc are symlinks
+      to ${cfg.passwordFilesLocation}. Tools like passwd and useradd do not support
+      this, and passwords set with passwd can be lost. Either set
+      `users.mutableUsers = false` and declare your users and their passwords in
+      your configuration, or store the password files in a mutable /etc.
+    '';
+
     systemd = {
 
       # Create home directories, do not create /var/empty even if that's a user's
diff --git a/nixos/tests/userborn-immutable-etc.nix b/nixos/tests/userborn-immutable-etc.nix
index 4e9f8eac25b5..113da72eb229 100644
--- a/nixos/tests/userborn-immutable-etc.nix
+++ b/nixos/tests/userborn-immutable-etc.nix
@@ -5,6 +5,7 @@ let
 
   common = {
     services.userborn.enable = true;
+    users.mutableUsers = false;
     networking.useNetworkd = true;
     system.etc.overlay = {
       enable = true;
diff --git a/nixos/tests/userborn-subids-immutable-etc.nix b/nixos/tests/userborn-subids-immutable-etc.nix
index b459f4029f21..0cb53862a8af 100644
--- a/nixos/tests/userborn-subids-immutable-etc.nix
+++ b/nixos/tests/userborn-subids-immutable-etc.nix
@@ -6,6 +6,7 @@
 let
   common = {
     services.userborn.enable = true;
+    users.mutableUsers = false;
     networking.useNetworkd = true;
     system.etc.overlay = {
       enable = true;
diff --git a/nixos/tests/userborn-subids-mutable-etc.nix b/nixos/tests/userborn-subids-mutable-etc.nix
index a8d3cff3fecd..489d18626225 100644
--- a/nixos/tests/userborn-subids-mutable-etc.nix
+++ b/nixos/tests/userborn-subids-mutable-etc.nix
@@ -16,6 +16,7 @@
         passwordFilesLocation = "/var/lib/nixos";
       };
 
+      users.mutableUsers = false;
       users.users.alice.isNormalUser = true;
 
       specialisation.with-bob.configuration = {
