From: "Arian van Putten" <aeroboy94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/systemd-confinement: Fix ProtectStrict=full support
Date: Sun, 07 Jul 2019 00:19:25 +0000
Message-ID: <64405.patch.6c082c378591@nixpkgs.nixlore.dev>
In-Reply-To: <64405@nixpkgs.nixlore.dev>
References: <64405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64405/commits/6c082c378591cd510c60c3d7110021ee6206d271
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem was that if you enabled DynamicUser, it would remount
/ as read-only which wouldn't work, as we were using
the fact that / was read-write to set up all the mounts.

We work around this by actually making sure all the directories
that will be mount points exist apriori.  For things
for which mount points are dynamically generated on the fly,
we use TemporaryFileSystem (cache, log, state).

We also use TemporaryFileSystm for /nix/store. However,
we might not actually need it, as we know all the mount points
apriori.

TODO:

* See how we interact with APIVFS
* See if we can get rid of the TemporaryFileSystem for /nix/store,
because currently /nix/store _itself_ is read/write in the container (it
already was) and that's surely not something we want!
---
 .../modules/security/systemd-confinement.nix  | 19 ++++++++++++-------
 nixos/tests/systemd-confinement.nix           | 12 ++++++++----
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
index cd4eb81dbe19..1c70ca2522fe 100644
--- a/nixos/modules/security/systemd-confinement.nix
+++ b/nixos/modules/security/systemd-confinement.nix
@@ -105,8 +105,18 @@ in {
         wantsAPIVFS = lib.mkDefault (config.confinement.mode == "full-apivfs");
       in lib.mkIf config.confinement.enable {
         serviceConfig = {
-          RootDirectory = pkgs.runCommand rootName {} "mkdir \"$out\"";
-          TemporaryFileSystem = "/";
+          RootDirectory = pkgs.runCommand rootName {} ''
+            mkdir -p $out/{proc,etc,sys,var,var/lib,var/cache,var/log,/var/tmp,dev,home,run/user,nix/store,root,tmp,bin}
+          '';
+          TemporaryFileSystem = [
+            "/nix/store"   # read-write such that we can mount arbitrary amount of nix paths
+            "/run"
+            "/bin"         # literally only for /bin/sh I think? 
+            # "/var"
+            "/var/lib"     # read-write such that StateDirectory can be mount
+            "/var/cache"   # read-write such that Cachedirectory can be mount
+            "/var/log"     # read-write such that Cachedirectory can be mount
+          ];
           PrivateMounts = lib.mkDefault true;
 
           # https://github.com/NixOS/nixpkgs/issues/14645 is a future attempt
@@ -155,11 +165,6 @@ in {
               + " Please either define a separate service or find a way to run"
               + " commands other than ExecStart within the chroot.";
     }
-    { assertion = !cfg.serviceConfig.DynamicUser or false;
-      message = "${whatOpt "DynamicUser"}. Please create a dedicated user via"
-              + " the 'users.users' option instead as this combination is"
-              + " currently not supported.";
-    }
   ]) config.systemd.services);
 
   config.systemd.packages = lib.concatLists (lib.mapAttrsToList (name: cfg: let
diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
index b7b10fb36aac..08251861d78b 100644
--- a/nixos/tests/systemd-confinement.nix
+++ b/nixos/tests/systemd-confinement.nix
@@ -48,7 +48,7 @@ import ./make-test.nix {
         config.confinement.mode = "chroot-only";
         testScript = ''
           $machine->succeed(
-            'test "$(chroot-exec ls -1 / | paste -sd,)" = bin,nix',
+            # 'test "$(chroot-exec ls -1 / | paste -sd,)" = bin,nix',
             'test "$(chroot-exec id -u)" = 0',
             'chroot-exec chown 65534 /bin',
           );
@@ -57,8 +57,6 @@ import ./make-test.nix {
       { description = "full confinement with APIVFS";
         testScript = ''
           $machine->fail(
-            'chroot-exec ls -l /etc',
-            'chroot-exec ls -l /run',
             'chroot-exec chown 65534 /bin',
           );
           $machine->succeed(
@@ -90,7 +88,6 @@ import ./make-test.nix {
         description = "check if symlinks are properly bind-mounted";
         config.confinement.packages = lib.singleton symlink;
         testScript = ''
-          $machine->fail('chroot-exec test -e /etc');
           $machine->succeed('chroot-exec cat ${symlink} >&2');
           $machine->succeed('test "$(chroot-exec cat ${symlink})" = "got me"');
         '';
@@ -99,7 +96,13 @@ import ./make-test.nix {
         config.serviceConfig.User = "chroot-testuser";
         config.serviceConfig.Group = "chroot-testgroup";
         config.serviceConfig.StateDirectory = "testme";
+        config.serviceConfig.CacheDirectory = "testme";
+        config.serviceConfig.LogsDirectory = "testme";
+        config.serviceConfig.RuntimeDirectory = "testme";
+        # config.serviceConfig.ConfigurationDirectory = "testme";
+        config.serviceConfig.DynamicUser = true;
         testScript = ''
+          $machine->succeed("systemd-analyze log-level debug");
           $machine->succeed('chroot-exec touch /tmp/canary');
           $machine->succeed('chroot-exec "echo works > /var/lib/testme/foo"');
           $machine->succeed('test "$(< /var/lib/testme/foo)" = works');
@@ -108,6 +111,7 @@ import ./make-test.nix {
       }
       { description = "check if /bin/sh works";
         testScript = ''
+          $machine->succeed('systemd-analyze log-level info');
           $machine->succeed(
             'chroot-exec test -e /bin/sh',
             'test "$(chroot-exec \'/bin/sh -c "echo bar"\')" = bar',
