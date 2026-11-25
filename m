From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/ccache: polish
Date: Wed, 25 Nov 2026 05:03:54 +0000
Message-ID: <592824.patch.68e8ae9e0c7c@nixpkgs.nixlore.dev>
In-Reply-To: <592824@nixpkgs.nixlore.dev>
References: <592824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592824/commits/68e8ae9e0c7cf30dd554526a326cfe83288d63f7
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make every use of `ccache` in a build sandbox use the same cache dir,
without relying on having the same `ccacheWrapper` overlay.

Add RFC-42-style `programs.ccache.settings` for configuring the cache.
---
 .../manual/release-notes/rl-2705.section.md   |  10 ++
 nixos/modules/programs/ccache.nix             | 122 +++++++++++++++---
 2 files changed, 112 insertions(+), 20 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 07db879c92e4..1ea47282f4ee 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -147,6 +147,16 @@
 
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
+- [`programs.ccache`](#opt-programs.ccache.enable) is polished up a little.
+  - When `programs.ccache.enable` is true, the configured cache directory is added to [](#opt-nix.settings.extra-sandbox-paths) for you.
+    An `/etc/ccache.conf` is also added to the sandbox, meaning that any use of `ccache` inside the build sandbox will use the configured cache.
+    (Previously, `pkgs.ccacheWrapper` had to be configured with an overlay if you wanted to use the same cache in a project separate from your NixOS configuration.
+    If Nix is configured not to use sandboxing, this remains the case.)
+  - The cache settings are configurable via [](#opt-programs.ccache.settings).
+    These settings are linked into the cache directory, so any `ccache` configured to use the same cache directory will use these settings.
+    In particular, per the previous bullet, any use of `ccache` inside the build sandbox will use these settings.
+    If Nix is configured not to use sandboxing, setting `CCACHE_DIR` in `pkgs.ccacheWrapper`'s `extraConfig` is all you need now.
+
 - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
diff --git a/nixos/modules/programs/ccache.nix b/nixos/modules/programs/ccache.nix
index 0651e37a2a36..84efb804f424 100644
--- a/nixos/modules/programs/ccache.nix
+++ b/nixos/modules/programs/ccache.nix
@@ -7,20 +7,102 @@
 
 let
   cfg = config.programs.ccache;
+
+  ccacheConfigFile = "${pkgs.writeText "ccache.conf" (
+    lib.concatMapAttrsStringSep "\n" renderConfigOption (lib.filterAttrs (_: v: v != [ ]) cfg.settings)
+  )}";
+  renderConfigOption = name: value: "${name} = ${genericToString value}";
+  genericToString =
+    value:
+    if builtins.isBool value then
+      lib.boolToString value
+    else if builtins.isList value then
+      builtins.concatStringsSep " " (map toString value)
+    else
+      toString value;
+
+  sloppinessEnum = lib.types.enum [
+    "clang_index_store"
+    "file_stat_matches"
+    "file_stat_matches_ctime"
+    "gcno_cwd"
+    "incbin"
+    "include_file_ctime"
+    "include_file_mtime"
+    "ivfsoverlay"
+    "locale"
+    "modules"
+    "pch_defines"
+    "random_seed"
+    "system_headers"
+    "time_macros"
+  ];
 in
 {
   options.programs.ccache = {
     # host configuration
-    enable = lib.mkEnableOption "CCache, a compiler cache for fast recompilation of C/C++ code";
+    enable =
+      let
+        opt = lib.mkEnableOption "ccache, a compiler cache for fast recompilation of C/C++ code";
+      in
+      opt
+      // {
+        description = ''
+          ${opt.description}
+
+          Enabling this option will add the cache directory
+          ({option}`programs.ccache.cacheDir`) to your Nix build sandbox, along
+          with two Nix store files; without this, ccache can't function inside
+          the sandbox. You may want to think through the implications for your
+          security model.
+        '';
+      };
     cacheDir = lib.mkOption {
       type = lib.types.path;
-      description = "CCache directory";
+      description = "ccache directory";
       default = "/var/cache/ccache";
     };
+    owner = lib.mkOption {
+      type = lib.types.str;
+      default = "root";
+      description = "Owner of ccache directory";
+    };
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "nixbld";
+      description = "Group owner of ccache directory";
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = with lib.types; attrsOf anything;
+        options = {
+          sloppiness = lib.mkOption {
+            type = lib.types.listOf sloppinessEnum;
+            description = ''
+              List of ways for ccache to relax some checks in order to increase
+              the hit rate.
+
+              random_seed will remain in the list if other items are added. To
+              reset the entire list, use mkForce.
+            '';
+            defaultText = lib.literalExpression "[ \"random_seed\" ]";
+          };
+          umask = lib.mkOption {
+            type = lib.types.str;
+            description = "Specifies the umask for files and directories in the cache directory, as an octal integer.";
+            default = "007";
+          };
+        };
+        config.sloppiness = [ "random_seed" ];
+      };
+      description = "Options for the cache-specific configuration file. See man:ccache(1) for details.";
+    };
+
     # target configuration
     packageNames = lib.mkOption {
       type = lib.types.listOf lib.types.str;
-      description = "Nix top-level packages to be compiled using CCache";
+      description = "Nix top-level packages to be compiled using ccache";
       default = [ ];
       example = [
         "wxwidgets_3_2"
@@ -28,16 +110,6 @@ in
         "libav_all"
       ];
     };
-    owner = lib.mkOption {
-      type = lib.types.str;
-      default = "root";
-      description = "Owner of CCache directory";
-    };
-    group = lib.mkOption {
-      type = lib.types.str;
-      default = "nixbld";
-      description = "Group owner of CCache directory";
-    };
     trace = lib.mkOption {
       type = lib.types.bool;
       default = true;
@@ -48,7 +120,22 @@ in
   config = lib.mkMerge [
     # host configuration
     (lib.mkIf cfg.enable {
-      systemd.tmpfiles.rules = [ "d ${cfg.cacheDir} 0770 ${cfg.owner} ${cfg.group} -" ];
+      nix.settings.extra-sandbox-paths = [
+        cfg.cacheDir
+        ccacheConfigFile
+        "/etc/ccache.conf=${pkgs.writeText "ccache.conf" ''
+          cache_dir = ${cfg.cacheDir}
+        ''}"
+      ];
+
+      systemd.tmpfiles.settings."10-nixos-ccache" = {
+        ${cfg.cacheDir}.d = {
+          mode = "0770";
+          user = cfg.owner;
+          inherit (cfg) group;
+        };
+        "${cfg.cacheDir}/ccache.conf"."L+".argument = ccacheConfigFile;
+      };
 
       # "nix-ccache --show-stats" and "nix-ccache --clear"
       security.wrappers.nix-ccache = {
@@ -100,16 +187,11 @@ in
         (self: super: {
           ccacheWrapper = super.ccacheWrapper.override {
             extraConfig = ''
-              export CCACHE_COMPRESS=1
-              export CCACHE_SLOPPINESS=random_seed
               export CCACHE_DIR="${cfg.cacheDir}"
-              export CCACHE_UMASK=007
               if [ ! -d "$CCACHE_DIR" ]; then
                 echo "====="
                 echo "Directory '$CCACHE_DIR' does not exist"
-                echo "Please create it with:"
-                echo "  sudo mkdir -m0770 '$CCACHE_DIR'"
-                echo "  sudo chown ${cfg.owner}:${cfg.group} '$CCACHE_DIR'"
+                echo "Please create it and ensure that $(whoami) has access"
                 echo "====="
                 exit 1
               fi
