From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/systemd-confinement: Bindmount /usr/bin/env
Date: Sun, 07 Jul 2019 00:19:26 +0000
Message-ID: <64405.patch.870f2fe8090f@nixpkgs.nixlore.dev>
In-Reply-To: <64405@nixpkgs.nixlore.dev>
References: <64405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64405/commits/870f2fe8090f8b4cfcc06ef91a0055de620540d9
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/security/systemd-confinement.nix  | 26 ++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
index 1c70ca2522fe..b23dd9088c1d 100644
--- a/nixos/modules/security/systemd-confinement.nix
+++ b/nixos/modules/security/systemd-confinement.nix
@@ -59,6 +59,21 @@ in {
         '';
       };
 
+      options.confinement.usrbinenv = lib.mkOption {
+        type = types.nullOr types.path;
+        default = topLevelConfig.environment.usrbinenv;
+        defaultText = "config.environment.usrbinenv";
+        example = lib.literalExample "\${pkgs.busybox}/bin/env";
+        description = ''
+          The program to make available as <filename>/usr/bin/env</filename> inside
+          the chroot. If this is set to <literal>null</literal>, no
+          <filename>/usr/bin/env</filename> is provided at all.
+
+          This is useful for some scripts in NixOS, which often find an executable
+          in PATH by calling <filename>/usr/bin/env</filename>.
+        '';
+      };
+
       options.confinement.binSh = lib.mkOption {
         type = types.nullOr types.path;
         default = toplevelConfig.environment.binsh;
@@ -106,7 +121,7 @@ in {
       in lib.mkIf config.confinement.enable {
         serviceConfig = {
           RootDirectory = pkgs.runCommand rootName {} ''
-            mkdir -p $out/{proc,etc,sys,var,var/lib,var/cache,var/log,/var/tmp,dev,home,run/user,nix/store,root,tmp,bin}
+            mkdir -p $out/{proc,usr/bin,etc,sys,var,var/lib,var/cache,var/log,/var/tmp,dev,home,run/user,nix/store,root,tmp,bin}
           '';
           TemporaryFileSystem = [
             "/nix/store"   # read-write such that we can mount arbitrary amount of nix paths
@@ -182,13 +197,18 @@ in {
 
       echo '[Service]' > "$serviceFile"
 
-      # /bin/sh is special here, because the option value could contain a
-      # symlink and we need to properly resolve it.
+      # /bin/sh and /usr/bin/env are special here, because the option value
+      # could contain a symlink and we need to properly resolve it.
       ${lib.optionalString (cfg.confinement.binSh != null) ''
         binsh=${lib.escapeShellArg cfg.confinement.binSh}
         realprog="$(readlink -e "$binsh")"
         echo "BindReadOnlyPaths=$realprog:/bin/sh" >> "$serviceFile"
       ''}
+      ${lib.optionalString (cfg.confinement.usrbinenv != null) ''
+        usrbinenv=${lib.escapeShellArg cfg.confinement.usrbinenv}
+        realprog="$(readlink -e "$usrbinenv")"
+        echo "BindReadOnlyPaths=$realprog:/usr/bin/env" >> "$serviceFile"
+      ''}
 
       while read storePath; do
         if [ -L "$storePath" ]; then
