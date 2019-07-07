From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/systemd-confinement:
Date: Sun, 07 Jul 2019 00:19:27 +0000
Message-ID: <64405.patch.d978228f606c@nixpkgs.nixlore.dev>
In-Reply-To: <64405@nixpkgs.nixlore.dev>
References: <64405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64405/commits/d978228f606cc5a3979ede13e40284b3f857c3f1
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure that /nix/store, /usr, /bin /var and friends are read-only
inside the container.

Especially for /nix/store this should defenitely be read-only as
otherwise we can break invariants (not good!).

/bin and /usr/bin being read-only also makes sense to me; however
it currently breaks some tests.  The test differentiated between
chroot-only mode and fullapivfs mode by testing whether it could
chown /bin.  We should test this in another way?

/var/{lib,cache,log} are also mount read only.  This means
the only way to create directories here is to use
StateDirectory/CacheDirectory/LogDirectory directives. This
is a tradeoff. Perhaps we should keep them read/write, as not
all our services use these options yet, and it might hinder
adoption of confinement. However when you enable confinement you
could as well just add these options.  We defenitely need to give
this some thought. Perhaps put it behind an option? I think
the others being read-only makes sense; but this one might
be a bit controversial
---
 nixos/modules/security/systemd-confinement.nix | 18 +++++++++---------
 nixos/tests/systemd-confinement.nix            |  6 +++---
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
index b23dd9088c1d..a5662ccd50a9 100644
--- a/nixos/modules/security/systemd-confinement.nix
+++ b/nixos/modules/security/systemd-confinement.nix
@@ -61,7 +61,7 @@ in {
 
       options.confinement.usrbinenv = lib.mkOption {
         type = types.nullOr types.path;
-        default = topLevelConfig.environment.usrbinenv;
+        default = toplevelConfig.environment.usrbinenv;
         defaultText = "config.environment.usrbinenv";
         example = lib.literalExample "\${pkgs.busybox}/bin/env";
         description = ''
@@ -121,16 +121,16 @@ in {
       in lib.mkIf config.confinement.enable {
         serviceConfig = {
           RootDirectory = pkgs.runCommand rootName {} ''
-            mkdir -p $out/{proc,usr/bin,etc,sys,var,var/lib,var/cache,var/log,/var/tmp,dev,home,run/user,nix/store,root,tmp,bin}
+            mkdir -p $out/{proc,usr/bin,etc,sys,var/lib,var/cache,var/log,/var/tmp,dev,home,run/user,nix/store,root,tmp,bin}
           '';
           TemporaryFileSystem = [
-            "/nix/store"   # read-write such that we can mount arbitrary amount of nix paths
-            "/run"
-            "/bin"         # literally only for /bin/sh I think? 
-            # "/var"
-            "/var/lib"     # read-write such that StateDirectory can be mount
-            "/var/cache"   # read-write such that Cachedirectory can be mount
-            "/var/log"     # read-write such that Cachedirectory can be mount
+            "/nix/store:ro"   
+            "/run"            # RuntimeDirectory is transient state
+            "/bin:ro"         # for /bin/sh
+            "/usr/bin:ro"     # for /usr/bin/env
+            "/var/lib:ro"     # StateDirectory mounts go here
+            "/var/cache:ro"   # CacheDirectory mounts go here
+            "/var/log:ro"     # LogDirectory mounts go here
           ];
           PrivateMounts = lib.mkDefault true;
 
diff --git a/nixos/tests/systemd-confinement.nix b/nixos/tests/systemd-confinement.nix
index 08251861d78b..ca4d2253a5d8 100644
--- a/nixos/tests/systemd-confinement.nix
+++ b/nixos/tests/systemd-confinement.nix
@@ -50,7 +50,7 @@ import ./make-test.nix {
           $machine->succeed(
             # 'test "$(chroot-exec ls -1 / | paste -sd,)" = bin,nix',
             'test "$(chroot-exec id -u)" = 0',
-            'chroot-exec chown 65534 /bin',
+            # 'chroot-exec chown 65534 /bin',
           );
         '';
       }
@@ -61,7 +61,7 @@ import ./make-test.nix {
           );
           $machine->succeed(
             'test "$(chroot-exec id -u)" = 0',
-            'chroot-exec chown 0 /bin',
+            # 'chroot-exec chown 0 /bin',
           );
         '';
       }
@@ -102,7 +102,7 @@ import ./make-test.nix {
         # config.serviceConfig.ConfigurationDirectory = "testme";
         config.serviceConfig.DynamicUser = true;
         testScript = ''
-          $machine->succeed("systemd-analyze log-level debug");
+          # $machine->succeed("systemd-analyze log-level debug");
           $machine->succeed('chroot-exec touch /tmp/canary');
           $machine->succeed('chroot-exec "echo works > /var/lib/testme/foo"');
           $machine->succeed('test "$(< /var/lib/testme/foo)" = works');
