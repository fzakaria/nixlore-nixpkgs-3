From: "Guillaume Maudoux" <layus.on@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] types: Error out on deprecated /var/run in shell
Date: Sun, 05 May 2019 16:52:57 +0000
Message-ID: <60996.patch.72155baf81f3@nixpkgs.nixlore.dev>
In-Reply-To: <60996@nixpkgs.nixlore.dev>
References: <60996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60996/commits/72155baf81f30bbc72af3b95e74e8230c2ab6e48
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/var/run is deprecated, shells should not use it anymore.
It would also be the right place to check that store paths are not used.
---
 lib/types.nix                               | 7 +++++++
 nixos/modules/config/shells-environment.nix | 2 +-
 nixos/modules/config/users-groups.nix       | 2 +-
 nixos/modules/programs/shadow.nix           | 2 +-
 4 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/lib/types.nix b/lib/types.nix
index b225119299da..de45bbe0deb8 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -239,6 +239,13 @@ rec {
       check = x: (package.check x) && (hasAttr "shellPath" x);
     };
 
+    shell = either path shellPackage // {
+      check = x: (path.check x || shellPackage.check) &&
+        builtins.substring 0 8 (toString x) != "/var/run" || throw ''
+          /var/run is deprecated. Please use ${builtins.substring 4 100 (toString x)} instead of ${x} for your shell.
+        '';
+    };
+
     path = mkOptionType {
       name = "path";
       # Hacky: there is no ‘isPath’ primop.
diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 6379b52870ea..aed3e602a328 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -142,7 +142,7 @@ in
         No need to mention <literal>/bin/sh</literal>
         here, it is placed into this list implicitly.
       '';
-      type = types.listOf (types.either types.shellPackage types.path);
+      type = types.listOf types.shell;
     };
 
   };
diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index c3f228c9bcc4..ca46fce92c38 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -119,7 +119,7 @@ let
       };
 
       shell = mkOption {
-        type = types.either types.shellPackage types.path;
+        type = types.shell;
         default = pkgs.shadow;
         defaultText = "pkgs.shadow";
         example = literalExample "pkgs.bashInteractive";
diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
index 8ec4169207db..c933a0b3649f 100644
--- a/nixos/modules/programs/shadow.nix
+++ b/nixos/modules/programs/shadow.nix
@@ -50,7 +50,7 @@ in
         used outside the store (in particular in /etc/passwd).
       '';
       example = literalExample "pkgs.zsh";
-      type = types.either types.path types.shellPackage;
+      type = types.shell;
     };
 
   };
