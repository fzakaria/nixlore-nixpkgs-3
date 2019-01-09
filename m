From: "Ding Xiang Fei" <6884440+dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] Linux concourse build (#1)
Date: Wed, 09 Jan 2019 06:49:44 +0000
Message-ID: <53690.patch.0b178d8e67a5@nixpkgs.nixlore.dev>
In-Reply-To: <53690@nixpkgs.nixlore.dev>
References: <53690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53690/commits/0b178d8e67a5cea28fb649baafc432a7d7258626
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* concourse: init at 4.3-unstable

* WIP

* add toplevl packages

* make concourse build on linux

* concourse: init at 4.3-unstable

* WIP

* add toplevl packages

* packr

* bump concourse version

* service definition

* change some defaults
---
 nixos/modules/misc/ids.nix                    |    2 +
 nixos/modules/module-list.nix                 |    2 +
 .../continuous-integration/concourse/web.nix  |  229 +
 .../concourse/worker.nix                      |  201 +
 .../concourse/assets/main/default.nix         |   36 +
 .../concourse/assets/main/yarn.nix            | 3794 +++++++++++++++++
 .../concourse/assets/resources/default.nix    |   11 +
 .../docker-image-resource/default.nix         |  108 +
 .../resources/docker-image-resource/deps.nix  |  222 +
 .../docker-image-resource/timeout.patch       |   13 +
 .../assets/resources/git-resource/default.nix |   88 +
 .../assets/resources/make-resource-dir.nix    |   16 +
 .../registry-image-resource/default.nix       |   69 +
 .../registry-image-resource/deps.nix          |  332 ++
 .../resources/time-resource/default.nix       |   72 +
 .../assets/resources/time-resource/deps.nix   |   32 +
 .../concourse/default.nix                     |   63 +
 .../continuous-integration/concourse/deps.nix | 2222 ++++++++++
 .../concourse/garden-runc/default.nix         |   75 +
 .../concourse/garden-runc/grootfs/default.nix |   23 +
 .../concourse/garden-runc/grootfs/deps.nix    |    3 +
 .../concourse/garden-runc/init.nix            |   27 +
 .../concourse/garden-runc/nstar.nix           |   27 +
 pkgs/development/tools/go-packr/default.nix   |   21 +
 pkgs/development/tools/go-packr/deps.nix      |   52 +
 pkgs/top-level/all-packages.nix               |    7 +-
 26 files changed, 7746 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/continuous-integration/concourse/web.nix
 create mode 100644 nixos/modules/services/continuous-integration/concourse/worker.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/deps.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/timeout.patch
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/make-resource-dir.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/deps.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/deps.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/deps.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/default.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/deps.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/garden-runc/init.nix
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/garden-runc/nstar.nix
 create mode 100644 pkgs/development/tools/go-packr/default.nix
 create mode 100644 pkgs/development/tools/go-packr/deps.nix

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 5c30e512a1b3..21b03b1dc418 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -331,6 +331,7 @@
       zeronet = 304;
       lirc = 305;
       lidarr = 306;
+      concourse = 307;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -622,6 +623,7 @@
       zeronet = 304;
       lirc = 305;
       lidarr = 306;
+      concourse = 307;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ae7a3a783d3f..c0fb6624c3fc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -195,6 +195,8 @@
   ./services/continuous-integration/buildbot/master.nix
   ./services/continuous-integration/buildbot/worker.nix
   ./services/continuous-integration/buildkite-agent.nix
+  ./services/continuous-integration/concourse/web.nix
+  ./services/continuous-integration/concourse/worker.nix
   ./services/continuous-integration/hail.nix
   ./services/continuous-integration/hydra/default.nix
   ./services/continuous-integration/gitlab-runner.nix
diff --git a/nixos/modules/services/continuous-integration/concourse/web.nix b/nixos/modules/services/continuous-integration/concourse/web.nix
new file mode 100644
index 000000000000..87369efd8de3
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/concourse/web.nix
@@ -0,0 +1,229 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.concourse-web;
+in
+{
+  options = {
+    services.concourse-web = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Whether to enable the Concourse continuous integration web server.
+        '';
+      };
+
+      user = mkOption {
+        default = "concourse";
+        type = types.str;
+        description = ''
+          User the Concourse web server should execute under.
+        '';
+      };
+
+      group = mkOption {
+        default = "concourse";
+        type = types.str;
+        description = ''
+          Group the Concourse web server should execute under.
+        '';
+      };
+
+      extraGroups = mkOption {
+        type = with types; listOf str;
+        default = [];
+        description = ''
+          List of extra groups that Concourse user should be a part of.
+        '';
+      };
+
+      bind-ip = mkOption {
+        default = "0.0.0.0";
+        example = "localhost";
+        type = types.str;
+        description = ''
+          Specifies the bind address on which the Concourse web interface listens.
+          Defaults to the wildcard IPv4 address.
+        '';
+      };
+
+      bind-port = mkOption {
+        default = 8080;
+        type = types.int;
+        description = ''
+          Specifies the bind port on which the Concourse web interface listens.
+        '';
+      };
+
+      session-signing-key = mkOption {
+        type = types.str;
+        example = "/root/session-signing-key";
+        description = ''
+          Specifies the session signing key.
+        '';
+      };
+
+      tsa-host-key = mkOption {
+        type = types.str;
+        example = "/root/tsa-host-key";
+        description = ''
+          Specifies the TSA host key.
+        '';
+      };
+
+      tsa-authorized-keys = mkOption {
+        type = types.str;
+        example = "/root/tsa-authorized-keys";
+        description = ''
+          Specifies the file containing the list of public keys of workers acceptable by TSA.
+        '';
+      };
+
+      postgres-host = mkOption {
+        default = "127.0.0.1";
+        type = with types; nullOr str;
+        example = "localhost";
+        description = ''
+          Specifies the PostgreSQL host containing ATC database.
+          Defaults to "127.0.0.1".
+        '';
+      };
+
+      postgres-port = mkOption {
+        default = 5432;
+        type = with types; nullOr int;
+        example = 5432;
+        description = ''
+          Specifies the PostgreSQL port containing ATC database.
+          Defaults to 5432.
+        '';
+      };
+
+      postgres-user = mkOption {
+        default = "postgres";
+        type = types.str;
+        example = "postgres";
+        description = ''
+          Specifies the PostgreSQL user.
+        '';
+      };
+
+      postgres-password = mkOption {
+        default = null;
+        type = with types; nullOr str;
+        example = "password";
+        description = ''
+          Specifies the PostgreSQL password.
+        '';
+      };
+
+      postgres-socket = mkOption {
+        default = null;
+        type = with types; nullOr str;
+        example = "/var/postgres/postgres.sock";
+        description = ''
+          Specifies the PostgreSQL Unix socket.
+        '';
+      };
+
+      postgres-database = mkOption {
+        default = "atc";
+        type = types.str;
+        description = ''
+          Specifies the PostgreSQL ATC database.
+          Defaults to "atc";
+        '';
+      };
+
+      extraArgs = mkOption {
+        default = {};
+        type = with types; attrsOf str;
+        example = ''
+          {
+            tsa-bind-ip = "0.0.0.0";
+            tsa-bind-port = "2222";
+          }
+        '';
+        description = ''
+          Specifies the extra arguments supplied to `concourse web` invocation.
+          This will be transformed into `systemd` arguments.
+        '';
+      };
+
+      environment = mkOption {
+        default = {};
+        type = with types; attrsOf str;
+        example = ''
+          {
+            CONCOURSE_TSA_BIND_IP = "0.0.0.0";
+            CONCOURSE_TSA_BIND_PORT = "2222";
+          }
+        '';
+        description = ''
+          Specifies the extra environment variables supplied to `concourse web` invocation.
+        '';
+      };
+    };
+  };
+
+  #### implementation
+  config =
+  let
+    extraArgs =
+      concatMap
+        (x: x)
+        (mapAttrsToList
+          (name: value: [ "--${name}" value])
+          cfg.extraArgs);
+    regularArgs =
+      concatMap
+        (arg: [ "--${arg}" cfg.${arg} ])
+        [
+          "bind-ip"
+          "bind-port"
+          "session-signing-key"
+          "tsa-host-key"
+          "tsa-authorized-keys"
+          "postgres-user"
+          "postgres-database"
+        ]
+      ++ (
+        if isNull cfg.postgres-socket then
+          [
+            "--postgres-host" cfg.postgres-host
+            "--postgres-port" cfg.postgres-port
+          ]
+        else
+          [ "--postgres-socket" cfg.postgres-socket ]
+      )
+      ++ optionals (!isNull cfg.postgres-password) [ "--postgres-password" cfg.postgres-password ];
+    args = concatStringsSep " " (map escapeShellArgs [regularArgs extraArgs]);
+  in
+    mkIf cfg.enable {
+      users.groups = optional (cfg.group == "concourse") {
+        name = "concourse";
+        gid = config.ids.gids.concourse;
+      };
+
+      users.users = optional (cfg.user == "concourse") {
+        name = "concourse";
+        description = "concourse user";
+        createHome = false;
+        group = cfg.group;
+        extraGroups = cfg.extraGroups;
+        useDefaultShell = false;
+        uid = config.ids.uids.concourse;
+      };
+
+      systemd.services.concourse-web = {
+        description = "Concourse CI Web Server";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig.User = cfg.user;
+        environment = config.environment.sessionVariables // cfg.environment;
+
+        serviceConfig.ExecStart = "${pkgs.concourse}/bin/concourse web ${builtins.replaceStrings [ "'" ] [ "\"" ] args}";
+      };
+    };
+}
diff --git a/nixos/modules/services/continuous-integration/concourse/worker.nix b/nixos/modules/services/continuous-integration/concourse/worker.nix
new file mode 100644
index 000000000000..e4d4141f6ffb
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/concourse/worker.nix
@@ -0,0 +1,201 @@
+{ config, lib, pkgs, ... }:
+with lib;
+let
+  cfg = config.services.concourse-worker;
+in
+{
+  options = {
+    services.concourse-worker = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+
+        description = ''
+          Whether to enable the Concourse continuous integration worker.
+        '';
+      };
+
+      name = mkOption {
+        default = null;
+        example = "localhost";
+        type = with types; nullOr str;
+        description = ''
+          The name to set for the worker during registration.
+          If not specified, the hostname will be used.
+        '';
+      };
+
+      team = mkOption {
+        default = null;
+        example = "team";
+        type = with types; nullOr str;
+        description = ''
+          The name of the team that this worker will be assigned to.
+        '';
+      };
+
+      bind-ip = mkOption {
+        default = "127.0.0.1";
+        example = "localhost";
+        type = types.str;
+        description = ''
+          Specifies the bind address on which the Concourse web interface listens.
+          Defaults to the wildcard IPv4 address.
+        '';
+      };
+
+      bind-port = mkOption {
+        default = 7777;
+        type = types.int;
+        description = ''
+          Specifies the bind port on which the Concourse web interface listens.
+        '';
+      };
+
+      asset-dir = mkOption {
+        default = "/tmp/garden-asset";
+        type = types.str;
+        description = ''
+          Specifies the location where garden extracts its binary assets.
+        '';
+      };
+
+      work-dir = mkOption {
+        type = types.str;
+        default = "/var/run/concourse";
+        example = "/var/run/concourse";
+        description = ''
+          Directory in which to place container data.
+        '';
+      };
+
+      tsa-host = mkOption {
+        type = types.str;
+        default = "127.0.0.1:2222";
+        description = ''
+          TSA host to forward the worker through. Can be specified multiple times.
+          Defaults to "127.0.0.1:2222".
+        '';
+      };
+
+      tsa-public-key = mkOption {
+        type = types.str;
+        description = ''
+          File containing a public key to expect from the TSA.
+        '';
+      };
+
+      tsa-worker-private-key = mkOption {
+        type = types.str;
+        description = ''
+          File containing the private key to use when authenticating to the TSA.
+        '';
+      };
+
+      baggageclaim-bind-ip = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = ''
+          Specifies the IP address on which the Baggageclaim listens.
+        '';
+      };
+
+      baggageclaim-bind-port = mkOption {
+        type = types.int;
+        default = 7788;
+        description = ''
+          Specifies the port on which the Baggageclaim listens.
+        '';
+      };
+
+      extraArgs = mkOption {
+        default = {};
+        type = with types; attrsOf str;
+        example = ''
+          {
+            tsa-host = "127.0.0.1";
+            tsa-port = "2222";
+          }
+        '';
+        description = ''
+          Specifies the extra arguments supplied to `concourse web` invocation.
+          This will be transformed into `systemd` arguments.
+        '';
+      };
+
+      environment = mkOption {
+        default = {};
+        type = with types; attrsOf str;
+        example = ''
+          {
+            CONCOURSE_TSA_BIND_IP = "0.0.0.0";
+            CONCOURSE_TSA_BIND_PORT = "2222";
+          }
+        '';
+        description = ''
+          Specifies the extra environment variables supplied to `concourse web` invocation.
+        '';
+      };
+    };
+  };
+
+  #### implementation
+  config =
+  let
+    garden-runc = pkgs.garden-runc.override {
+      extractDir = cfg.asset-dir;
+    };
+    extraArgs =
+      concatMap
+        (x: x)
+        (mapAttrsToList
+          (name: value: [ "--${name}" value ])
+          cfg.extraArgs);
+    maybeArgs =
+      concatMap
+        (arg: optionals (!isNull cfg.${arg}) [ "--${arg}" cfg.${arg} ])
+        [
+          "name"
+          "team"
+        ];
+    regularArgs =
+      concatMap
+        (arg: [ "--${arg}" cfg.${arg} ])
+        [
+          "baggageclaim-bind-ip"
+          "baggageclaim-bind-port"
+          "bind-ip"
+          "bind-port"
+          "tsa-host"
+          "tsa-public-key"
+          "tsa-worker-private-key"
+          "work-dir"
+        ]
+      ++ [
+        "--garden-bin" "${garden-runc}/bin/gdn"
+        "--resource-types" "${pkgs.concourse.resourceDir}"
+      ];
+    args = concatStringsSep " " (map escapeShellArgs [regularArgs extraArgs]);
+  in
+    mkIf cfg.enable {
+      systemd.services.concourse-worker = {
+        description = "Concourse CI Worker";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = config.environment.sessionVariables // cfg.environment;
+        path = with pkgs; [
+          bash
+          findutils
+          gnugrep
+          gnused
+          gnutar
+          gzip
+          iproute
+          iptables
+          utillinux
+        ];
+
+        serviceConfig.ExecStart = "${pkgs.concourse}/bin/concourse worker ${builtins.replaceStrings [ "'" ] [ "\"" ] args}";
+      };
+    };
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix
new file mode 100644
index 000000000000..52830f4c76c9
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/main/default.nix
@@ -0,0 +1,36 @@
+{
+  gmp,
+  nodePackages,
+  patchelf,
+  src,
+  stdenv,
+  zlib,
+  mkYarnPackage,
+}:
+mkYarnPackage {
+  name = "concourse-main-assets";
+  nativeBuildInputs = [ nodePackages.yarn patchelf ];
+  inherit src;
+  yarnNix = ./yarn.nix;
+  pkgConfig = {
+    elm = {
+      postInstall = ''
+        find . -type f -executable -exec patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" {} \;
+        find . -type f -executable -exec patchelf --set-rpath "${gmp}/lib:${zlib}/lib" {} \;
+      '';
+    };
+  };
+  yarnFlags = [
+    "--offline"
+    "--frozen-lockfile"
+  ];
+  preBuild = ''
+    mkdir -p elm_home
+    export HOME=`realpath elm_home`
+    yarn build
+  '';
+  installPhase = ''
+    mkdir -p $out
+    cp -R ./web/public $out/
+  '';
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix b/pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix
new file mode 100644
index 000000000000..7c347ee1597c
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/main/yarn.nix
@@ -0,0 +1,3794 @@
+{fetchurl, linkFarm}: rec {
+  offline_cache = linkFarm "offline" packages;
+  packages = [
+
+    {
+      name = "abbrev-1.1.1.tgz";
+      path = fetchurl {
+        name = "abbrev-1.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/abbrev/-/abbrev-1.1.1.tgz";
+        sha1 = "f8f2c887ad10bf67f634f005b6987fed3179aac8";
+      };
+    }
+
+    {
+      name = "ajv-4.11.8.tgz";
+      path = fetchurl {
+        name = "ajv-4.11.8.tgz";
+        url  = "https://registry.yarnpkg.com/ajv/-/ajv-4.11.8.tgz";
+        sha1 = "82ffb02b29e662ae53bdc20af15947706739c536";
+      };
+    }
+
+    {
+      name = "ajv-5.5.2.tgz";
+      path = fetchurl {
+        name = "ajv-5.5.2.tgz";
+        url  = "https://registry.yarnpkg.com/ajv/-/ajv-5.5.2.tgz";
+        sha1 = "73b5eeca3fab653e3d3f9422b341ad42205dc965";
+      };
+    }
+
+    {
+      name = "amdefine-1.0.1.tgz";
+      path = fetchurl {
+        name = "amdefine-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/amdefine/-/amdefine-1.0.1.tgz";
+        sha1 = "4a5282ac164729e93619bcfd3ad151f817ce91f5";
+      };
+    }
+
+    {
+      name = "ansi-regex-2.1.1.tgz";
+      path = fetchurl {
+        name = "ansi-regex-2.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/ansi-regex/-/ansi-regex-2.1.1.tgz";
+        sha1 = "c3b33ab5ee360d86e0e628f0468ae7ef27d654df";
+      };
+    }
+
+    {
+      name = "ansi-regex-3.0.0.tgz";
+      path = fetchurl {
+        name = "ansi-regex-3.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/ansi-regex/-/ansi-regex-3.0.0.tgz";
+        sha1 = "ed0317c322064f79466c02966bddb605ab37d998";
+      };
+    }
+
+    {
+      name = "ansi-styles-2.2.1.tgz";
+      path = fetchurl {
+        name = "ansi-styles-2.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-2.2.1.tgz";
+        sha1 = "b432dd3358b634cf75e1e4664368240533c1ddbe";
+      };
+    }
+
+    {
+      name = "ansi-styles-3.2.1.tgz";
+      path = fetchurl {
+        name = "ansi-styles-3.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/ansi-styles/-/ansi-styles-3.2.1.tgz";
+        sha1 = "41fbb20243e50b12be0f04b8dedbf07520ce841d";
+      };
+    }
+
+    {
+      name = "anymatch-1.3.2.tgz";
+      path = fetchurl {
+        name = "anymatch-1.3.2.tgz";
+        url  = "https://registry.yarnpkg.com/anymatch/-/anymatch-1.3.2.tgz";
+        sha1 = "553dcb8f91e3c889845dfdba34c77721b90b9d7a";
+      };
+    }
+
+    {
+      name = "anymatch-2.0.0.tgz";
+      path = fetchurl {
+        name = "anymatch-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/anymatch/-/anymatch-2.0.0.tgz";
+        sha1 = "bcb24b4f37934d9aa7ac17b4adaf89e7c76ef2eb";
+      };
+    }
+
+    {
+      name = "aproba-1.2.0.tgz";
+      path = fetchurl {
+        name = "aproba-1.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/aproba/-/aproba-1.2.0.tgz";
+        sha1 = "6802e6264efd18c790a1b0d517f0f2627bf2c94a";
+      };
+    }
+
+    {
+      name = "are-we-there-yet-1.1.5.tgz";
+      path = fetchurl {
+        name = "are-we-there-yet-1.1.5.tgz";
+        url  = "https://registry.yarnpkg.com/are-we-there-yet/-/are-we-there-yet-1.1.5.tgz";
+        sha1 = "4b35c2944f062a8bfcda66410760350fe9ddfc21";
+      };
+    }
+
+    {
+      name = "arr-diff-2.0.0.tgz";
+      path = fetchurl {
+        name = "arr-diff-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/arr-diff/-/arr-diff-2.0.0.tgz";
+        sha1 = "8f3b827f955a8bd669697e4a4256ac3ceae356cf";
+      };
+    }
+
+    {
+      name = "arr-diff-4.0.0.tgz";
+      path = fetchurl {
+        name = "arr-diff-4.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/arr-diff/-/arr-diff-4.0.0.tgz";
+        sha1 = "d6461074febfec71e7e15235761a329a5dc7c520";
+      };
+    }
+
+    {
+      name = "arr-flatten-1.1.0.tgz";
+      path = fetchurl {
+        name = "arr-flatten-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/arr-flatten/-/arr-flatten-1.1.0.tgz";
+        sha1 = "36048bbff4e7b47e136644316c99669ea5ae91f1";
+      };
+    }
+
+    {
+      name = "arr-union-3.1.0.tgz";
+      path = fetchurl {
+        name = "arr-union-3.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/arr-union/-/arr-union-3.1.0.tgz";
+        sha1 = "e39b09aea9def866a8f206e288af63919bae39c4";
+      };
+    }
+
+    {
+      name = "array-unique-0.2.1.tgz";
+      path = fetchurl {
+        name = "array-unique-0.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/array-unique/-/array-unique-0.2.1.tgz";
+        sha1 = "a1d97ccafcbc2625cc70fadceb36a50c58b01a53";
+      };
+    }
+
+    {
+      name = "array-unique-0.3.2.tgz";
+      path = fetchurl {
+        name = "array-unique-0.3.2.tgz";
+        url  = "https://registry.yarnpkg.com/array-unique/-/array-unique-0.3.2.tgz";
+        sha1 = "a894b75d4bc4f6cd679ef3244a9fd8f46ae2d428";
+      };
+    }
+
+    {
+      name = "asap-2.0.6.tgz";
+      path = fetchurl {
+        name = "asap-2.0.6.tgz";
+        url  = "https://registry.yarnpkg.com/asap/-/asap-2.0.6.tgz";
+        sha1 = "e50347611d7e690943208bbdafebcbc2fb866d46";
+      };
+    }
+
+    {
+      name = "asn1-0.2.3.tgz";
+      path = fetchurl {
+        name = "asn1-0.2.3.tgz";
+        url  = "https://registry.yarnpkg.com/asn1/-/asn1-0.2.3.tgz";
+        sha1 = "dac8787713c9966849fc8180777ebe9c1ddf3b86";
+      };
+    }
+
+    {
+      name = "assert-plus-1.0.0.tgz";
+      path = fetchurl {
+        name = "assert-plus-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/assert-plus/-/assert-plus-1.0.0.tgz";
+        sha1 = "f12e0f3c5d77b0b1cdd9146942e4e96c1e4dd525";
+      };
+    }
+
+    {
+      name = "assert-plus-0.2.0.tgz";
+      path = fetchurl {
+        name = "assert-plus-0.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/assert-plus/-/assert-plus-0.2.0.tgz";
+        sha1 = "d74e1b87e7affc0db8aadb7021f3fe48101ab234";
+      };
+    }
+
+    {
+      name = "assign-symbols-1.0.0.tgz";
+      path = fetchurl {
+        name = "assign-symbols-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/assign-symbols/-/assign-symbols-1.0.0.tgz";
+        sha1 = "59667f41fadd4f20ccbc2bb96b8d4f7f78ec0367";
+      };
+    }
+
+    {
+      name = "async-each-1.0.1.tgz";
+      path = fetchurl {
+        name = "async-each-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/async-each/-/async-each-1.0.1.tgz";
+        sha1 = "19d386a1d9edc6e7c1c85d388aedbcc56d33602d";
+      };
+    }
+
+    {
+      name = "async-2.6.0.tgz";
+      path = fetchurl {
+        name = "async-2.6.0.tgz";
+        url  = "https://registry.yarnpkg.com/async/-/async-2.6.0.tgz";
+        sha1 = "61a29abb6fcc026fea77e56d1c6ec53a795951f4";
+      };
+    }
+
+    {
+      name = "asynckit-0.4.0.tgz";
+      path = fetchurl {
+        name = "asynckit-0.4.0.tgz";
+        url  = "https://registry.yarnpkg.com/asynckit/-/asynckit-0.4.0.tgz";
+        sha1 = "c79ed97f7f34cb8f2ba1bc9790bcc366474b4b79";
+      };
+    }
+
+    {
+      name = "atob-2.1.2.tgz";
+      path = fetchurl {
+        name = "atob-2.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/atob/-/atob-2.1.2.tgz";
+        sha1 = "6d9517eb9e030d2436666651e86bd9f6f13533c9";
+      };
+    }
+
+    {
+      name = "autoprefixer-6.7.7.tgz";
+      path = fetchurl {
+        name = "autoprefixer-6.7.7.tgz";
+        url  = "https://registry.yarnpkg.com/autoprefixer/-/autoprefixer-6.7.7.tgz";
+        sha1 = "1dbd1c835658e35ce3f9984099db00585c782014";
+      };
+    }
+
+    {
+      name = "aws-sign2-0.6.0.tgz";
+      path = fetchurl {
+        name = "aws-sign2-0.6.0.tgz";
+        url  = "https://registry.yarnpkg.com/aws-sign2/-/aws-sign2-0.6.0.tgz";
+        sha1 = "14342dd38dbcc94d0e5b87d763cd63612c0e794f";
+      };
+    }
+
+    {
+      name = "aws-sign2-0.7.0.tgz";
+      path = fetchurl {
+        name = "aws-sign2-0.7.0.tgz";
+        url  = "https://registry.yarnpkg.com/aws-sign2/-/aws-sign2-0.7.0.tgz";
+        sha1 = "b46e890934a9591f2d2f6f86d7e6a9f1b3fe76a8";
+      };
+    }
+
+    {
+      name = "aws4-1.7.0.tgz";
+      path = fetchurl {
+        name = "aws4-1.7.0.tgz";
+        url  = "https://registry.yarnpkg.com/aws4/-/aws4-1.7.0.tgz";
+        sha1 = "d4d0e9b9dbfca77bf08eeb0a8a471550fe39e289";
+      };
+    }
+
+    {
+      name = "aws4-1.8.0.tgz";
+      path = fetchurl {
+        name = "aws4-1.8.0.tgz";
+        url  = "https://registry.yarnpkg.com/aws4/-/aws4-1.8.0.tgz";
+        sha1 = "f0e003d9ca9e7f59c7a508945d7b2ef9a04a542f";
+      };
+    }
+
+    {
+      name = "balanced-match-1.0.0.tgz";
+      path = fetchurl {
+        name = "balanced-match-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/balanced-match/-/balanced-match-1.0.0.tgz";
+        sha1 = "89b4d199ab2bee49de164ea02b89ce462d71b767";
+      };
+    }
+
+    {
+      name = "base-0.11.2.tgz";
+      path = fetchurl {
+        name = "base-0.11.2.tgz";
+        url  = "https://registry.yarnpkg.com/base/-/base-0.11.2.tgz";
+        sha1 = "7bde5ced145b6d551a90db87f83c558b4eb48a8f";
+      };
+    }
+
+    {
+      name = "bcrypt-pbkdf-1.0.1.tgz";
+      path = fetchurl {
+        name = "bcrypt-pbkdf-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/bcrypt-pbkdf/-/bcrypt-pbkdf-1.0.1.tgz";
+        sha1 = "63bc5dcb61331b92bc05fd528953c33462a06f8d";
+      };
+    }
+
+    {
+      name = "binary-extensions-1.12.0.tgz";
+      path = fetchurl {
+        name = "binary-extensions-1.12.0.tgz";
+        url  = "https://registry.yarnpkg.com/binary-extensions/-/binary-extensions-1.12.0.tgz";
+        sha1 = "c2d780f53d45bba8317a8902d4ceeaf3a6385b14";
+      };
+    }
+
+    {
+      name = "binary-0.3.0.tgz";
+      path = fetchurl {
+        name = "binary-0.3.0.tgz";
+        url  = "https://registry.yarnpkg.com/binary/-/binary-0.3.0.tgz";
+        sha1 = "9f60553bc5ce8c3386f3b553cff47462adecaa79";
+      };
+    }
+
+    {
+      name = "binstall-1.2.0.tgz";
+      path = fetchurl {
+        name = "binstall-1.2.0.tgz";
+        url  = "http://registry.npmjs.org/binstall/-/binstall-1.2.0.tgz";
+        sha1 = "6b2c0f580b9e3c607f50ef7a22a54ce9fdc8d933";
+      };
+    }
+
+    {
+      name = "binwrap-0.2.0.tgz";
+      path = fetchurl {
+        name = "binwrap-0.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/binwrap/-/binwrap-0.2.0.tgz";
+        sha1 = "572d0f48c4e767d72d622f0b805ed7ce1db16f9a";
+      };
+    }
+
+    {
+      name = "bl-1.1.2.tgz";
+      path = fetchurl {
+        name = "bl-1.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/bl/-/bl-1.1.2.tgz";
+        sha1 = "fdca871a99713aa00d19e3bbba41c44787a65398";
+      };
+    }
+
+    {
+      name = "block-stream-0.0.9.tgz";
+      path = fetchurl {
+        name = "block-stream-0.0.9.tgz";
+        url  = "https://registry.yarnpkg.com/block-stream/-/block-stream-0.0.9.tgz";
+        sha1 = "13ebfe778a03205cfe03751481ebb4b3300c126a";
+      };
+    }
+
+    {
+      name = "bluebird-3.5.1.tgz";
+      path = fetchurl {
+        name = "bluebird-3.5.1.tgz";
+        url  = "https://registry.yarnpkg.com/bluebird/-/bluebird-3.5.1.tgz";
+        sha1 = "d9551f9de98f1fcda1e683d17ee91a0602ee2eb9";
+      };
+    }
+
+    {
+      name = "boom-2.10.1.tgz";
+      path = fetchurl {
+        name = "boom-2.10.1.tgz";
+        url  = "https://registry.yarnpkg.com/boom/-/boom-2.10.1.tgz";
+        sha1 = "39c8918ceff5799f83f9492a848f625add0c766f";
+      };
+    }
+
+    {
+      name = "boom-4.3.1.tgz";
+      path = fetchurl {
+        name = "boom-4.3.1.tgz";
+        url  = "https://registry.yarnpkg.com/boom/-/boom-4.3.1.tgz";
+        sha1 = "4f8a3005cb4a7e3889f749030fd25b96e01d2e31";
+      };
+    }
+
+    {
+      name = "boom-5.2.0.tgz";
+      path = fetchurl {
+        name = "boom-5.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/boom/-/boom-5.2.0.tgz";
+        sha1 = "5dd9da6ee3a5f302077436290cb717d3f4a54e02";
+      };
+    }
+
+    {
+      name = "brace-expansion-1.1.11.tgz";
+      path = fetchurl {
+        name = "brace-expansion-1.1.11.tgz";
+        url  = "https://registry.yarnpkg.com/brace-expansion/-/brace-expansion-1.1.11.tgz";
+        sha1 = "3c7fcbf529d87226f3d2f52b966ff5271eb441dd";
+      };
+    }
+
+    {
+      name = "braces-1.8.5.tgz";
+      path = fetchurl {
+        name = "braces-1.8.5.tgz";
+        url  = "https://registry.yarnpkg.com/braces/-/braces-1.8.5.tgz";
+        sha1 = "ba77962e12dff969d6b76711e914b737857bf6a7";
+      };
+    }
+
+    {
+      name = "braces-2.3.2.tgz";
+      path = fetchurl {
+        name = "braces-2.3.2.tgz";
+        url  = "https://registry.yarnpkg.com/braces/-/braces-2.3.2.tgz";
+        sha1 = "5979fd3f14cd531565e5fa2df1abfff1dfaee729";
+      };
+    }
+
+    {
+      name = "browserslist-1.7.7.tgz";
+      path = fetchurl {
+        name = "browserslist-1.7.7.tgz";
+        url  = "https://registry.yarnpkg.com/browserslist/-/browserslist-1.7.7.tgz";
+        sha1 = "0bd76704258be829b2398bb50e4b62d1a166b0b9";
+      };
+    }
+
+    {
+      name = "buffers-0.1.1.tgz";
+      path = fetchurl {
+        name = "buffers-0.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/buffers/-/buffers-0.1.1.tgz";
+        sha1 = "b24579c3bed4d6d396aeee6d9a8ae7f5482ab7bb";
+      };
+    }
+
+    {
+      name = "cache-base-1.0.1.tgz";
+      path = fetchurl {
+        name = "cache-base-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/cache-base/-/cache-base-1.0.1.tgz";
+        sha1 = "0a7f46416831c8b662ee36fe4e7c59d76f666ab2";
+      };
+    }
+
+    {
+      name = "camelcase-4.1.0.tgz";
+      path = fetchurl {
+        name = "camelcase-4.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/camelcase/-/camelcase-4.1.0.tgz";
+        sha1 = "d545635be1e33c542649c69173e5de6acfae34dd";
+      };
+    }
+
+    {
+      name = "caniuse-db-1.0.30000830.tgz";
+      path = fetchurl {
+        name = "caniuse-db-1.0.30000830.tgz";
+        url  = "https://registry.yarnpkg.com/caniuse-db/-/caniuse-db-1.0.30000830.tgz";
+        sha1 = "6e45255b345649fd15ff59072da1e12bb3de2f13";
+      };
+    }
+
+    {
+      name = "caseless-0.11.0.tgz";
+      path = fetchurl {
+        name = "caseless-0.11.0.tgz";
+        url  = "https://registry.yarnpkg.com/caseless/-/caseless-0.11.0.tgz";
+        sha1 = "715b96ea9841593cc33067923f5ec60ebda4f7d7";
+      };
+    }
+
+    {
+      name = "caseless-0.12.0.tgz";
+      path = fetchurl {
+        name = "caseless-0.12.0.tgz";
+        url  = "https://registry.yarnpkg.com/caseless/-/caseless-0.12.0.tgz";
+        sha1 = "1b681c21ff84033c826543090689420d187151dc";
+      };
+    }
+
+    {
+      name = "chainsaw-0.1.0.tgz";
+      path = fetchurl {
+        name = "chainsaw-0.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/chainsaw/-/chainsaw-0.1.0.tgz";
+        sha1 = "5eab50b28afe58074d0d58291388828b5e5fbc98";
+      };
+    }
+
+    {
+      name = "chalk-2.1.0.tgz";
+      path = fetchurl {
+        name = "chalk-2.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/chalk/-/chalk-2.1.0.tgz";
+        sha1 = "ac5becf14fa21b99c6c92ca7a7d7cfd5b17e743e";
+      };
+    }
+
+    {
+      name = "chalk-1.1.3.tgz";
+      path = fetchurl {
+        name = "chalk-1.1.3.tgz";
+        url  = "https://registry.yarnpkg.com/chalk/-/chalk-1.1.3.tgz";
+        sha1 = "a8115c55e4a702fe4d150abd3872822a7e09fc98";
+      };
+    }
+
+    {
+      name = "chokidar-cli-1.2.1.tgz";
+      path = fetchurl {
+        name = "chokidar-cli-1.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/chokidar-cli/-/chokidar-cli-1.2.1.tgz";
+        sha1 = "50574a63414174c5ac62f495abe09ae3cb6cb8b5";
+      };
+    }
+
+    {
+      name = "chokidar-1.6.0.tgz";
+      path = fetchurl {
+        name = "chokidar-1.6.0.tgz";
+        url  = "https://registry.yarnpkg.com/chokidar/-/chokidar-1.6.0.tgz";
+        sha1 = "90c32ad4802901d7713de532dc284e96a63ad058";
+      };
+    }
+
+    {
+      name = "chokidar-2.0.4.tgz";
+      path = fetchurl {
+        name = "chokidar-2.0.4.tgz";
+        url  = "https://registry.yarnpkg.com/chokidar/-/chokidar-2.0.4.tgz";
+        sha1 = "356ff4e2b0e8e43e322d18a372460bbcf3accd26";
+      };
+    }
+
+    {
+      name = "chownr-1.1.1.tgz";
+      path = fetchurl {
+        name = "chownr-1.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/chownr/-/chownr-1.1.1.tgz";
+        sha1 = "54726b8b8fff4df053c42187e801fb4412df1494";
+      };
+    }
+
+    {
+      name = "class-utils-0.3.6.tgz";
+      path = fetchurl {
+        name = "class-utils-0.3.6.tgz";
+        url  = "https://registry.yarnpkg.com/class-utils/-/class-utils-0.3.6.tgz";
+        sha1 = "f93369ae8b9a7ce02fd41faad0ca83033190c463";
+      };
+    }
+
+    {
+      name = "clean-css-3.4.28.tgz";
+      path = fetchurl {
+        name = "clean-css-3.4.28.tgz";
+        url  = "https://registry.yarnpkg.com/clean-css/-/clean-css-3.4.28.tgz";
+        sha1 = "bf1945e82fc808f55695e6ddeaec01400efd03ff";
+      };
+    }
+
+    {
+      name = "cliui-4.1.0.tgz";
+      path = fetchurl {
+        name = "cliui-4.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/cliui/-/cliui-4.1.0.tgz";
+        sha1 = "348422dbe82d800b3022eef4f6ac10bf2e4d1b49";
+      };
+    }
+
+    {
+      name = "co-4.6.0.tgz";
+      path = fetchurl {
+        name = "co-4.6.0.tgz";
+        url  = "https://registry.yarnpkg.com/co/-/co-4.6.0.tgz";
+        sha1 = "6ea6bdf3d853ae54ccb8e47bfa0bf3f9031fb184";
+      };
+    }
+
+    {
+      name = "code-point-at-1.1.0.tgz";
+      path = fetchurl {
+        name = "code-point-at-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/code-point-at/-/code-point-at-1.1.0.tgz";
+        sha1 = "0d070b4d043a5bea33a2f1a40e2edb3d9a4ccf77";
+      };
+    }
+
+    {
+      name = "collection-visit-1.0.0.tgz";
+      path = fetchurl {
+        name = "collection-visit-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/collection-visit/-/collection-visit-1.0.0.tgz";
+        sha1 = "4bc0373c164bc3291b4d368c829cf1a80a59dca0";
+      };
+    }
+
+    {
+      name = "color-convert-1.9.3.tgz";
+      path = fetchurl {
+        name = "color-convert-1.9.3.tgz";
+        url  = "https://registry.yarnpkg.com/color-convert/-/color-convert-1.9.3.tgz";
+        sha1 = "bb71850690e1f136567de629d2d5471deda4c1e8";
+      };
+    }
+
+    {
+      name = "color-name-1.1.3.tgz";
+      path = fetchurl {
+        name = "color-name-1.1.3.tgz";
+        url  = "https://registry.yarnpkg.com/color-name/-/color-name-1.1.3.tgz";
+        sha1 = "a7d0558bd89c42f795dd42328f740831ca53bc25";
+      };
+    }
+
+    {
+      name = "combined-stream-1.0.6.tgz";
+      path = fetchurl {
+        name = "combined-stream-1.0.6.tgz";
+        url  = "https://registry.yarnpkg.com/combined-stream/-/combined-stream-1.0.6.tgz";
+        sha1 = "723e7df6e801ac5613113a7e445a9b69cb632818";
+      };
+    }
+
+    {
+      name = "combined-stream-1.0.7.tgz";
+      path = fetchurl {
+        name = "combined-stream-1.0.7.tgz";
+        url  = "https://registry.yarnpkg.com/combined-stream/-/combined-stream-1.0.7.tgz";
+        sha1 = "2d1d24317afb8abe95d6d2c0b07b57813539d828";
+      };
+    }
+
+    {
+      name = "commander-2.8.1.tgz";
+      path = fetchurl {
+        name = "commander-2.8.1.tgz";
+        url  = "https://registry.yarnpkg.com/commander/-/commander-2.8.1.tgz";
+        sha1 = "06be367febfda0c330aa1e2a072d3dc9762425d4";
+      };
+    }
+
+    {
+      name = "commander-2.15.1.tgz";
+      path = fetchurl {
+        name = "commander-2.15.1.tgz";
+        url  = "https://registry.yarnpkg.com/commander/-/commander-2.15.1.tgz";
+        sha1 = "df46e867d0fc2aec66a34662b406a9ccafff5b0f";
+      };
+    }
+
+    {
+      name = "component-emitter-1.2.1.tgz";
+      path = fetchurl {
+        name = "component-emitter-1.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/component-emitter/-/component-emitter-1.2.1.tgz";
+        sha1 = "137918d6d78283f7df7a6b7c5a63e140e69425e6";
+      };
+    }
+
+    {
+      name = "concat-map-0.0.1.tgz";
+      path = fetchurl {
+        name = "concat-map-0.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/concat-map/-/concat-map-0.0.1.tgz";
+        sha1 = "d8a96bd77fd68df7793a73036a3ba0d5405d477b";
+      };
+    }
+
+    {
+      name = "console-control-strings-1.1.0.tgz";
+      path = fetchurl {
+        name = "console-control-strings-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/console-control-strings/-/console-control-strings-1.1.0.tgz";
+        sha1 = "3d7cf4464db6446ea644bf4b39507f9851008e8e";
+      };
+    }
+
+    {
+      name = "copy-descriptor-0.1.1.tgz";
+      path = fetchurl {
+        name = "copy-descriptor-0.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/copy-descriptor/-/copy-descriptor-0.1.1.tgz";
+        sha1 = "676f6eb3c39997c2ee1ac3a924fd6124748f578d";
+      };
+    }
+
+    {
+      name = "core-util-is-1.0.2.tgz";
+      path = fetchurl {
+        name = "core-util-is-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/core-util-is/-/core-util-is-1.0.2.tgz";
+        sha1 = "b5fd54220aa2bc5ab57aab7140c940754503c1a7";
+      };
+    }
+
+    {
+      name = "cross-spawn-4.0.0.tgz";
+      path = fetchurl {
+        name = "cross-spawn-4.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/cross-spawn/-/cross-spawn-4.0.0.tgz";
+        sha1 = "8254774ab4786b8c5b3cf4dfba66ce563932c252";
+      };
+    }
+
+    {
+      name = "cross-spawn-5.1.0.tgz";
+      path = fetchurl {
+        name = "cross-spawn-5.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/cross-spawn/-/cross-spawn-5.1.0.tgz";
+        sha1 = "e8bd0efee58fcff6f8f94510a0a554bbfa235449";
+      };
+    }
+
+    {
+      name = "cryptiles-2.0.5.tgz";
+      path = fetchurl {
+        name = "cryptiles-2.0.5.tgz";
+        url  = "https://registry.yarnpkg.com/cryptiles/-/cryptiles-2.0.5.tgz";
+        sha1 = "3bdfecdc608147c1c67202fa291e7dca59eaa3b8";
+      };
+    }
+
+    {
+      name = "cryptiles-3.1.2.tgz";
+      path = fetchurl {
+        name = "cryptiles-3.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/cryptiles/-/cryptiles-3.1.2.tgz";
+        sha1 = "a89fbb220f5ce25ec56e8c4aa8a4fd7b5b0d29fe";
+      };
+    }
+
+    {
+      name = "dashdash-1.14.1.tgz";
+      path = fetchurl {
+        name = "dashdash-1.14.1.tgz";
+        url  = "https://registry.yarnpkg.com/dashdash/-/dashdash-1.14.1.tgz";
+        sha1 = "853cfa0f7cbe2fed5de20326b8dd581035f6e2f0";
+      };
+    }
+
+    {
+      name = "debug-2.6.9.tgz";
+      path = fetchurl {
+        name = "debug-2.6.9.tgz";
+        url  = "https://registry.yarnpkg.com/debug/-/debug-2.6.9.tgz";
+        sha1 = "5d128515df134ff327e90a4c93f4e077a536341f";
+      };
+    }
+
+    {
+      name = "decamelize-2.0.0.tgz";
+      path = fetchurl {
+        name = "decamelize-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/decamelize/-/decamelize-2.0.0.tgz";
+        sha1 = "656d7bbc8094c4c788ea53c5840908c9c7d063c7";
+      };
+    }
+
+    {
+      name = "decode-uri-component-0.2.0.tgz";
+      path = fetchurl {
+        name = "decode-uri-component-0.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/decode-uri-component/-/decode-uri-component-0.2.0.tgz";
+        sha1 = "eb3913333458775cb84cd1a1fae062106bb87545";
+      };
+    }
+
+    {
+      name = "deep-extend-0.6.0.tgz";
+      path = fetchurl {
+        name = "deep-extend-0.6.0.tgz";
+        url  = "https://registry.yarnpkg.com/deep-extend/-/deep-extend-0.6.0.tgz";
+        sha1 = "c4fa7c95404a17a9c3e8ca7e1537312b736330ac";
+      };
+    }
+
+    {
+      name = "define-property-0.2.5.tgz";
+      path = fetchurl {
+        name = "define-property-0.2.5.tgz";
+        url  = "https://registry.yarnpkg.com/define-property/-/define-property-0.2.5.tgz";
+        sha1 = "c35b1ef918ec3c990f9a5bc57be04aacec5c8116";
+      };
+    }
+
+    {
+      name = "define-property-1.0.0.tgz";
+      path = fetchurl {
+        name = "define-property-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/define-property/-/define-property-1.0.0.tgz";
+        sha1 = "769ebaaf3f4a63aad3af9e8d304c9bbe79bfb0e6";
+      };
+    }
+
+    {
+      name = "define-property-2.0.2.tgz";
+      path = fetchurl {
+        name = "define-property-2.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/define-property/-/define-property-2.0.2.tgz";
+        sha1 = "d459689e8d654ba77e02a817f8710d702cb16e9d";
+      };
+    }
+
+    {
+      name = "delayed-stream-1.0.0.tgz";
+      path = fetchurl {
+        name = "delayed-stream-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/delayed-stream/-/delayed-stream-1.0.0.tgz";
+        sha1 = "df3ae199acadfb7d440aaae0b29e2272b24ec619";
+      };
+    }
+
+    {
+      name = "delegates-1.0.0.tgz";
+      path = fetchurl {
+        name = "delegates-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/delegates/-/delegates-1.0.0.tgz";
+        sha1 = "84c6e159b81904fdca59a0ef44cd870d31250f9a";
+      };
+    }
+
+    {
+      name = "detect-libc-1.0.3.tgz";
+      path = fetchurl {
+        name = "detect-libc-1.0.3.tgz";
+        url  = "https://registry.yarnpkg.com/detect-libc/-/detect-libc-1.0.3.tgz";
+        sha1 = "fa137c4bd698edf55cd5cd02ac559f91a4c4ba9b";
+      };
+    }
+
+    {
+      name = "ecc-jsbn-0.1.1.tgz";
+      path = fetchurl {
+        name = "ecc-jsbn-0.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/ecc-jsbn/-/ecc-jsbn-0.1.1.tgz";
+        sha1 = "0fc73a9ed5f0d53c38193398523ef7e543777505";
+      };
+    }
+
+    {
+      name = "electron-to-chromium-1.3.42.tgz";
+      path = fetchurl {
+        name = "electron-to-chromium-1.3.42.tgz";
+        url  = "https://registry.yarnpkg.com/electron-to-chromium/-/electron-to-chromium-1.3.42.tgz";
+        sha1 = "95c33bf01d0cc405556aec899fe61fd4d76ea0f9";
+      };
+    }
+
+    {
+      name = "elm-format-0.8.0.tgz";
+      path = fetchurl {
+        name = "elm-format-0.8.0.tgz";
+        url  = "https://registry.yarnpkg.com/elm-format/-/elm-format-0.8.0.tgz";
+        sha1 = "f0d59efd0414c081d3759c35e52d466cc5f7d62c";
+      };
+    }
+
+    {
+      name = "elm-test-0.18.12.tgz";
+      path = fetchurl {
+        name = "elm-test-0.18.12.tgz";
+        url  = "https://registry.yarnpkg.com/elm-test/-/elm-test-0.18.12.tgz";
+        sha1 = "8586a056980eb383fd35ad2ef2b74a6ee4c410f7";
+      };
+    }
+
+    {
+      name = "elm-0.18.0.tgz";
+      path = fetchurl {
+        name = "elm-0.18.0.tgz";
+        url  = "https://registry.yarnpkg.com/elm/-/elm-0.18.0.tgz";
+        sha1 = "919b8309cd939dfe2ff9d252d961b6c89509b970";
+      };
+    }
+
+    {
+      name = "errno-0.1.7.tgz";
+      path = fetchurl {
+        name = "errno-0.1.7.tgz";
+        url  = "https://registry.yarnpkg.com/errno/-/errno-0.1.7.tgz";
+        sha1 = "4684d71779ad39af177e3f007996f7c67c852618";
+      };
+    }
+
+    {
+      name = "escape-string-regexp-1.0.5.tgz";
+      path = fetchurl {
+        name = "escape-string-regexp-1.0.5.tgz";
+        url  = "https://registry.yarnpkg.com/escape-string-regexp/-/escape-string-regexp-1.0.5.tgz";
+        sha1 = "1b61c0562190a8dff6ae3bb2cf0200ca130b86d4";
+      };
+    }
+
+    {
+      name = "execa-0.7.0.tgz";
+      path = fetchurl {
+        name = "execa-0.7.0.tgz";
+        url  = "https://registry.yarnpkg.com/execa/-/execa-0.7.0.tgz";
+        sha1 = "944becd34cc41ee32a63a9faf27ad5a65fc59777";
+      };
+    }
+
+    {
+      name = "expand-brackets-0.1.5.tgz";
+      path = fetchurl {
+        name = "expand-brackets-0.1.5.tgz";
+        url  = "https://registry.yarnpkg.com/expand-brackets/-/expand-brackets-0.1.5.tgz";
+        sha1 = "df07284e342a807cd733ac5af72411e581d1177b";
+      };
+    }
+
+    {
+      name = "expand-brackets-2.1.4.tgz";
+      path = fetchurl {
+        name = "expand-brackets-2.1.4.tgz";
+        url  = "https://registry.yarnpkg.com/expand-brackets/-/expand-brackets-2.1.4.tgz";
+        sha1 = "b77735e315ce30f6b6eff0f83b04151a22449622";
+      };
+    }
+
+    {
+      name = "expand-range-1.8.2.tgz";
+      path = fetchurl {
+        name = "expand-range-1.8.2.tgz";
+        url  = "https://registry.yarnpkg.com/expand-range/-/expand-range-1.8.2.tgz";
+        sha1 = "a299effd335fe2721ebae8e257ec79644fc85337";
+      };
+    }
+
+    {
+      name = "extend-shallow-2.0.1.tgz";
+      path = fetchurl {
+        name = "extend-shallow-2.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/extend-shallow/-/extend-shallow-2.0.1.tgz";
+        sha1 = "51af7d614ad9a9f610ea1bafbb989d6b1c56890f";
+      };
+    }
+
+    {
+      name = "extend-shallow-3.0.2.tgz";
+      path = fetchurl {
+        name = "extend-shallow-3.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/extend-shallow/-/extend-shallow-3.0.2.tgz";
+        sha1 = "26a71aaf073b39fb2127172746131c2704028db8";
+      };
+    }
+
+    {
+      name = "extend-3.0.1.tgz";
+      path = fetchurl {
+        name = "extend-3.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/extend/-/extend-3.0.1.tgz";
+        sha1 = "a755ea7bc1adfcc5a31ce7e762dbaadc5e636444";
+      };
+    }
+
+    {
+      name = "extend-3.0.2.tgz";
+      path = fetchurl {
+        name = "extend-3.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/extend/-/extend-3.0.2.tgz";
+        sha1 = "f8b1136b4071fbd8eb140aff858b1019ec2915fa";
+      };
+    }
+
+    {
+      name = "extglob-0.3.2.tgz";
+      path = fetchurl {
+        name = "extglob-0.3.2.tgz";
+        url  = "https://registry.yarnpkg.com/extglob/-/extglob-0.3.2.tgz";
+        sha1 = "2e18ff3d2f49ab2765cec9023f011daa8d8349a1";
+      };
+    }
+
+    {
+      name = "extglob-2.0.4.tgz";
+      path = fetchurl {
+        name = "extglob-2.0.4.tgz";
+        url  = "https://registry.yarnpkg.com/extglob/-/extglob-2.0.4.tgz";
+        sha1 = "ad00fe4dc612a9232e8718711dc5cb5ab0285543";
+      };
+    }
+
+    {
+      name = "extsprintf-1.3.0.tgz";
+      path = fetchurl {
+        name = "extsprintf-1.3.0.tgz";
+        url  = "https://registry.yarnpkg.com/extsprintf/-/extsprintf-1.3.0.tgz";
+        sha1 = "96918440e3041a7a414f8c52e3c574eb3c3e1e05";
+      };
+    }
+
+    {
+      name = "extsprintf-1.4.0.tgz";
+      path = fetchurl {
+        name = "extsprintf-1.4.0.tgz";
+        url  = "https://registry.yarnpkg.com/extsprintf/-/extsprintf-1.4.0.tgz";
+        sha1 = "e2689f8f356fad62cca65a3a91c5df5f9551692f";
+      };
+    }
+
+    {
+      name = "fast-deep-equal-1.1.0.tgz";
+      path = fetchurl {
+        name = "fast-deep-equal-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/fast-deep-equal/-/fast-deep-equal-1.1.0.tgz";
+        sha1 = "c053477817c86b51daa853c81e059b733d023614";
+      };
+    }
+
+    {
+      name = "fast-json-stable-stringify-2.0.0.tgz";
+      path = fetchurl {
+        name = "fast-json-stable-stringify-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/fast-json-stable-stringify/-/fast-json-stable-stringify-2.0.0.tgz";
+        sha1 = "d5142c0caee6b1189f87d3a76111064f86c8bbf2";
+      };
+    }
+
+    {
+      name = "filename-regex-2.0.1.tgz";
+      path = fetchurl {
+        name = "filename-regex-2.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/filename-regex/-/filename-regex-2.0.1.tgz";
+        sha1 = "c1c4b9bee3e09725ddb106b75c1e301fe2f18b26";
+      };
+    }
+
+    {
+      name = "fill-range-2.2.4.tgz";
+      path = fetchurl {
+        name = "fill-range-2.2.4.tgz";
+        url  = "https://registry.yarnpkg.com/fill-range/-/fill-range-2.2.4.tgz";
+        sha1 = "eb1e773abb056dcd8df2bfdf6af59b8b3a936565";
+      };
+    }
+
+    {
+      name = "fill-range-4.0.0.tgz";
+      path = fetchurl {
+        name = "fill-range-4.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/fill-range/-/fill-range-4.0.0.tgz";
+        sha1 = "d544811d428f98eb06a63dc402d2403c328c38f7";
+      };
+    }
+
+    {
+      name = "find-elm-dependencies-1.0.2.tgz";
+      path = fetchurl {
+        name = "find-elm-dependencies-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/find-elm-dependencies/-/find-elm-dependencies-1.0.2.tgz";
+        sha1 = "737adc0ce34dfde0c3bf85f568658555329e4953";
+      };
+    }
+
+    {
+      name = "find-parent-dir-0.3.0.tgz";
+      path = fetchurl {
+        name = "find-parent-dir-0.3.0.tgz";
+        url  = "https://registry.yarnpkg.com/find-parent-dir/-/find-parent-dir-0.3.0.tgz";
+        sha1 = "33c44b429ab2b2f0646299c5f9f718f376ff8d54";
+      };
+    }
+
+    {
+      name = "find-up-3.0.0.tgz";
+      path = fetchurl {
+        name = "find-up-3.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/find-up/-/find-up-3.0.0.tgz";
+        sha1 = "49169f1d7993430646da61ecc5ae355c21c97b73";
+      };
+    }
+
+    {
+      name = "firstline-1.2.0.tgz";
+      path = fetchurl {
+        name = "firstline-1.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/firstline/-/firstline-1.2.0.tgz";
+        sha1 = "c9f4886e7f7fbf0afc12d71941dce06b192aea05";
+      };
+    }
+
+    {
+      name = "firstline-1.2.1.tgz";
+      path = fetchurl {
+        name = "firstline-1.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/firstline/-/firstline-1.2.1.tgz";
+        sha1 = "b88673c42009f8821fac2926e99720acee924fae";
+      };
+    }
+
+    {
+      name = "for-in-1.0.2.tgz";
+      path = fetchurl {
+        name = "for-in-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/for-in/-/for-in-1.0.2.tgz";
+        sha1 = "81068d295a8142ec0ac726c6e2200c30fb6d5e80";
+      };
+    }
+
+    {
+      name = "for-own-0.1.5.tgz";
+      path = fetchurl {
+        name = "for-own-0.1.5.tgz";
+        url  = "https://registry.yarnpkg.com/for-own/-/for-own-0.1.5.tgz";
+        sha1 = "5265c681a4f294dabbf17c9509b6763aa84510ce";
+      };
+    }
+
+    {
+      name = "forever-agent-0.6.1.tgz";
+      path = fetchurl {
+        name = "forever-agent-0.6.1.tgz";
+        url  = "https://registry.yarnpkg.com/forever-agent/-/forever-agent-0.6.1.tgz";
+        sha1 = "fbc71f0c41adeb37f96c577ad1ed42d8fdacca91";
+      };
+    }
+
+    {
+      name = "form-data-1.0.1.tgz";
+      path = fetchurl {
+        name = "form-data-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/form-data/-/form-data-1.0.1.tgz";
+        sha1 = "ae315db9a4907fa065502304a66d7733475ee37c";
+      };
+    }
+
+    {
+      name = "form-data-2.1.4.tgz";
+      path = fetchurl {
+        name = "form-data-2.1.4.tgz";
+        url  = "https://registry.yarnpkg.com/form-data/-/form-data-2.1.4.tgz";
+        sha1 = "33c183acf193276ecaa98143a69e94bfee1750d1";
+      };
+    }
+
+    {
+      name = "form-data-2.3.2.tgz";
+      path = fetchurl {
+        name = "form-data-2.3.2.tgz";
+        url  = "https://registry.yarnpkg.com/form-data/-/form-data-2.3.2.tgz";
+        sha1 = "4970498be604c20c005d4f5c23aecd21d6b49099";
+      };
+    }
+
+    {
+      name = "fragment-cache-0.2.1.tgz";
+      path = fetchurl {
+        name = "fragment-cache-0.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/fragment-cache/-/fragment-cache-0.2.1.tgz";
+        sha1 = "4290fad27f13e89be7f33799c6bc5a0abfff0d19";
+      };
+    }
+
+    {
+      name = "fs-extra-0.30.0.tgz";
+      path = fetchurl {
+        name = "fs-extra-0.30.0.tgz";
+        url  = "https://registry.yarnpkg.com/fs-extra/-/fs-extra-0.30.0.tgz";
+        sha1 = "f233ffcc08d4da7d432daa449776989db1df93f0";
+      };
+    }
+
+    {
+      name = "fs-minipass-1.2.5.tgz";
+      path = fetchurl {
+        name = "fs-minipass-1.2.5.tgz";
+        url  = "https://registry.yarnpkg.com/fs-minipass/-/fs-minipass-1.2.5.tgz";
+        sha1 = "06c277218454ec288df77ada54a03b8702aacb9d";
+      };
+    }
+
+    {
+      name = "fs.realpath-1.0.0.tgz";
+      path = fetchurl {
+        name = "fs.realpath-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/fs.realpath/-/fs.realpath-1.0.0.tgz";
+        sha1 = "1504ad2523158caa40db4a2787cb01411994ea4f";
+      };
+    }
+
+    {
+      name = "fsevents-1.1.2.tgz";
+      path = fetchurl {
+        name = "fsevents-1.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/fsevents/-/fsevents-1.1.2.tgz";
+        sha1 = "3282b713fb3ad80ede0e9fcf4611b5aa6fc033f4";
+      };
+    }
+
+    {
+      name = "fsevents-1.2.4.tgz";
+      path = fetchurl {
+        name = "fsevents-1.2.4.tgz";
+        url  = "https://registry.yarnpkg.com/fsevents/-/fsevents-1.2.4.tgz";
+        sha1 = "f41dcb1af2582af3692da36fc55cbd8e1041c426";
+      };
+    }
+
+    {
+      name = "fstream-ignore-1.0.5.tgz";
+      path = fetchurl {
+        name = "fstream-ignore-1.0.5.tgz";
+        url  = "https://registry.yarnpkg.com/fstream-ignore/-/fstream-ignore-1.0.5.tgz";
+        sha1 = "9c31dae34767018fe1d249b24dada67d092da105";
+      };
+    }
+
+    {
+      name = "fstream-1.0.11.tgz";
+      path = fetchurl {
+        name = "fstream-1.0.11.tgz";
+        url  = "https://registry.yarnpkg.com/fstream/-/fstream-1.0.11.tgz";
+        sha1 = "5c1fb1f117477114f0632a0eb4b71b3cb0fd3171";
+      };
+    }
+
+    {
+      name = "gauge-2.7.4.tgz";
+      path = fetchurl {
+        name = "gauge-2.7.4.tgz";
+        url  = "https://registry.yarnpkg.com/gauge/-/gauge-2.7.4.tgz";
+        sha1 = "2c03405c7538c39d7eb37b317022e325fb018bf7";
+      };
+    }
+
+    {
+      name = "generate-function-2.0.0.tgz";
+      path = fetchurl {
+        name = "generate-function-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/generate-function/-/generate-function-2.0.0.tgz";
+        sha1 = "6858fe7c0969b7d4e9093337647ac79f60dfbe74";
+      };
+    }
+
+    {
+      name = "generate-object-property-1.2.0.tgz";
+      path = fetchurl {
+        name = "generate-object-property-1.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/generate-object-property/-/generate-object-property-1.2.0.tgz";
+        sha1 = "9c0e1c40308ce804f4783618b937fa88f99d50d0";
+      };
+    }
+
+    {
+      name = "get-caller-file-1.0.3.tgz";
+      path = fetchurl {
+        name = "get-caller-file-1.0.3.tgz";
+        url  = "https://registry.yarnpkg.com/get-caller-file/-/get-caller-file-1.0.3.tgz";
+        sha1 = "f978fa4c90d1dfe7ff2d6beda2a515e713bdcf4a";
+      };
+    }
+
+    {
+      name = "get-stream-3.0.0.tgz";
+      path = fetchurl {
+        name = "get-stream-3.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/get-stream/-/get-stream-3.0.0.tgz";
+        sha1 = "8e943d1358dc37555054ecbe2edb05aa174ede14";
+      };
+    }
+
+    {
+      name = "get-value-2.0.6.tgz";
+      path = fetchurl {
+        name = "get-value-2.0.6.tgz";
+        url  = "https://registry.yarnpkg.com/get-value/-/get-value-2.0.6.tgz";
+        sha1 = "dc15ca1c672387ca76bd37ac0a395ba2042a2c28";
+      };
+    }
+
+    {
+      name = "getpass-0.1.7.tgz";
+      path = fetchurl {
+        name = "getpass-0.1.7.tgz";
+        url  = "https://registry.yarnpkg.com/getpass/-/getpass-0.1.7.tgz";
+        sha1 = "5eff8e3e684d569ae4cb2b1282604e8ba62149fa";
+      };
+    }
+
+    {
+      name = "glob-base-0.3.0.tgz";
+      path = fetchurl {
+        name = "glob-base-0.3.0.tgz";
+        url  = "https://registry.yarnpkg.com/glob-base/-/glob-base-0.3.0.tgz";
+        sha1 = "dbb164f6221b1c0b1ccf82aea328b497df0ea3c4";
+      };
+    }
+
+    {
+      name = "glob-parent-2.0.0.tgz";
+      path = fetchurl {
+        name = "glob-parent-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/glob-parent/-/glob-parent-2.0.0.tgz";
+        sha1 = "81383d72db054fcccf5336daa902f182f6edbb28";
+      };
+    }
+
+    {
+      name = "glob-parent-3.1.0.tgz";
+      path = fetchurl {
+        name = "glob-parent-3.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/glob-parent/-/glob-parent-3.1.0.tgz";
+        sha1 = "9e6af6299d8d3bd2bd40430832bd113df906c5ae";
+      };
+    }
+
+    {
+      name = "glob-7.1.2.tgz";
+      path = fetchurl {
+        name = "glob-7.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/glob/-/glob-7.1.2.tgz";
+        sha1 = "c19c9df9a028702d678612384a6552404c636d15";
+      };
+    }
+
+    {
+      name = "glob-7.1.3.tgz";
+      path = fetchurl {
+        name = "glob-7.1.3.tgz";
+        url  = "https://registry.yarnpkg.com/glob/-/glob-7.1.3.tgz";
+        sha1 = "3960832d3f1574108342dafd3a67b332c0969df1";
+      };
+    }
+
+    {
+      name = "graceful-fs-4.1.11.tgz";
+      path = fetchurl {
+        name = "graceful-fs-4.1.11.tgz";
+        url  = "https://registry.yarnpkg.com/graceful-fs/-/graceful-fs-4.1.11.tgz";
+        sha1 = "0e8bdfe4d1ddb8854d64e04ea7c00e2a026e5658";
+      };
+    }
+
+    {
+      name = "graceful-readlink-1.0.1.tgz";
+      path = fetchurl {
+        name = "graceful-readlink-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/graceful-readlink/-/graceful-readlink-1.0.1.tgz";
+        sha1 = "4cafad76bc62f02fa039b2f94e9a3dd3a391a725";
+      };
+    }
+
+    {
+      name = "har-schema-1.0.5.tgz";
+      path = fetchurl {
+        name = "har-schema-1.0.5.tgz";
+        url  = "https://registry.yarnpkg.com/har-schema/-/har-schema-1.0.5.tgz";
+        sha1 = "d263135f43307c02c602afc8fe95970c0151369e";
+      };
+    }
+
+    {
+      name = "har-schema-2.0.0.tgz";
+      path = fetchurl {
+        name = "har-schema-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/har-schema/-/har-schema-2.0.0.tgz";
+        sha1 = "a94c2224ebcac04782a0d9035521f24735b7ec92";
+      };
+    }
+
+    {
+      name = "har-validator-2.0.6.tgz";
+      path = fetchurl {
+        name = "har-validator-2.0.6.tgz";
+        url  = "https://registry.yarnpkg.com/har-validator/-/har-validator-2.0.6.tgz";
+        sha1 = "cdcbc08188265ad119b6a5a7c8ab70eecfb5d27d";
+      };
+    }
+
+    {
+      name = "har-validator-4.2.1.tgz";
+      path = fetchurl {
+        name = "har-validator-4.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/har-validator/-/har-validator-4.2.1.tgz";
+        sha1 = "33481d0f1bbff600dd203d75812a6a5fba002e2a";
+      };
+    }
+
+    {
+      name = "har-validator-5.0.3.tgz";
+      path = fetchurl {
+        name = "har-validator-5.0.3.tgz";
+        url  = "https://registry.yarnpkg.com/har-validator/-/har-validator-5.0.3.tgz";
+        sha1 = "ba402c266194f15956ef15e0fcf242993f6a7dfd";
+      };
+    }
+
+    {
+      name = "har-validator-5.1.0.tgz";
+      path = fetchurl {
+        name = "har-validator-5.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/har-validator/-/har-validator-5.1.0.tgz";
+        sha1 = "44657f5688a22cfd4b72486e81b3a3fb11742c29";
+      };
+    }
+
+    {
+      name = "has-ansi-2.0.0.tgz";
+      path = fetchurl {
+        name = "has-ansi-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/has-ansi/-/has-ansi-2.0.0.tgz";
+        sha1 = "34f5049ce1ecdf2b0649af3ef24e45ed35416d91";
+      };
+    }
+
+    {
+      name = "has-flag-1.0.0.tgz";
+      path = fetchurl {
+        name = "has-flag-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/has-flag/-/has-flag-1.0.0.tgz";
+        sha1 = "9d9e793165ce017a00f00418c43f942a7b1d11fa";
+      };
+    }
+
+    {
+      name = "has-flag-2.0.0.tgz";
+      path = fetchurl {
+        name = "has-flag-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/has-flag/-/has-flag-2.0.0.tgz";
+        sha1 = "e8207af1cc7b30d446cc70b734b5e8be18f88d51";
+      };
+    }
+
+    {
+      name = "has-unicode-2.0.1.tgz";
+      path = fetchurl {
+        name = "has-unicode-2.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/has-unicode/-/has-unicode-2.0.1.tgz";
+        sha1 = "e0e6fe6a28cf51138855e086d1691e771de2a8b9";
+      };
+    }
+
+    {
+      name = "has-value-0.3.1.tgz";
+      path = fetchurl {
+        name = "has-value-0.3.1.tgz";
+        url  = "https://registry.yarnpkg.com/has-value/-/has-value-0.3.1.tgz";
+        sha1 = "7b1f58bada62ca827ec0a2078025654845995e1f";
+      };
+    }
+
+    {
+      name = "has-value-1.0.0.tgz";
+      path = fetchurl {
+        name = "has-value-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/has-value/-/has-value-1.0.0.tgz";
+        sha1 = "18b281da585b1c5c51def24c930ed29a0be6b177";
+      };
+    }
+
+    {
+      name = "has-values-0.1.4.tgz";
+      path = fetchurl {
+        name = "has-values-0.1.4.tgz";
+        url  = "https://registry.yarnpkg.com/has-values/-/has-values-0.1.4.tgz";
+        sha1 = "6d61de95d91dfca9b9a02089ad384bff8f62b771";
+      };
+    }
+
+    {
+      name = "has-values-1.0.0.tgz";
+      path = fetchurl {
+        name = "has-values-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/has-values/-/has-values-1.0.0.tgz";
+        sha1 = "95b0b63fec2146619a6fe57fe75628d5a39efe4f";
+      };
+    }
+
+    {
+      name = "hawk-3.1.3.tgz";
+      path = fetchurl {
+        name = "hawk-3.1.3.tgz";
+        url  = "https://registry.yarnpkg.com/hawk/-/hawk-3.1.3.tgz";
+        sha1 = "078444bd7c1640b0fe540d2c9b73d59678e8e1c4";
+      };
+    }
+
+    {
+      name = "hawk-6.0.2.tgz";
+      path = fetchurl {
+        name = "hawk-6.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/hawk/-/hawk-6.0.2.tgz";
+        sha1 = "af4d914eb065f9b5ce4d9d11c1cb2126eecc3038";
+      };
+    }
+
+    {
+      name = "hoek-2.16.3.tgz";
+      path = fetchurl {
+        name = "hoek-2.16.3.tgz";
+        url  = "https://registry.yarnpkg.com/hoek/-/hoek-2.16.3.tgz";
+        sha1 = "20bb7403d3cea398e91dc4710a8ff1b8274a25ed";
+      };
+    }
+
+    {
+      name = "hoek-4.2.1.tgz";
+      path = fetchurl {
+        name = "hoek-4.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/hoek/-/hoek-4.2.1.tgz";
+        sha1 = "9634502aa12c445dd5a7c5734b572bb8738aacbb";
+      };
+    }
+
+    {
+      name = "http-signature-1.1.1.tgz";
+      path = fetchurl {
+        name = "http-signature-1.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/http-signature/-/http-signature-1.1.1.tgz";
+        sha1 = "df72e267066cd0ac67fb76adf8e134a8fbcf91bf";
+      };
+    }
+
+    {
+      name = "http-signature-1.2.0.tgz";
+      path = fetchurl {
+        name = "http-signature-1.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/http-signature/-/http-signature-1.2.0.tgz";
+        sha1 = "9aecd925114772f3d95b65a60abb8f7c18fbace1";
+      };
+    }
+
+    {
+      name = "iconv-lite-0.4.24.tgz";
+      path = fetchurl {
+        name = "iconv-lite-0.4.24.tgz";
+        url  = "https://registry.yarnpkg.com/iconv-lite/-/iconv-lite-0.4.24.tgz";
+        sha1 = "2022b4b25fbddc21d2f524974a474aafe733908b";
+      };
+    }
+
+    {
+      name = "ignore-walk-3.0.1.tgz";
+      path = fetchurl {
+        name = "ignore-walk-3.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/ignore-walk/-/ignore-walk-3.0.1.tgz";
+        sha1 = "a83e62e7d272ac0e3b551aaa82831a19b69f82f8";
+      };
+    }
+
+    {
+      name = "image-size-0.5.5.tgz";
+      path = fetchurl {
+        name = "image-size-0.5.5.tgz";
+        url  = "https://registry.yarnpkg.com/image-size/-/image-size-0.5.5.tgz";
+        sha1 = "09dfd4ab9d20e29eb1c3e80b8990378df9e3cb9c";
+      };
+    }
+
+    {
+      name = "inflight-1.0.6.tgz";
+      path = fetchurl {
+        name = "inflight-1.0.6.tgz";
+        url  = "https://registry.yarnpkg.com/inflight/-/inflight-1.0.6.tgz";
+        sha1 = "49bd6331d7d02d0c09bc910a1075ba8165b56df9";
+      };
+    }
+
+    {
+      name = "inherits-2.0.3.tgz";
+      path = fetchurl {
+        name = "inherits-2.0.3.tgz";
+        url  = "https://registry.yarnpkg.com/inherits/-/inherits-2.0.3.tgz";
+        sha1 = "633c2c83e3da42a502f52466022480f4208261de";
+      };
+    }
+
+    {
+      name = "ini-1.3.5.tgz";
+      path = fetchurl {
+        name = "ini-1.3.5.tgz";
+        url  = "https://registry.yarnpkg.com/ini/-/ini-1.3.5.tgz";
+        sha1 = "eee25f56db1c9ec6085e0c22778083f596abf927";
+      };
+    }
+
+    {
+      name = "invert-kv-1.0.0.tgz";
+      path = fetchurl {
+        name = "invert-kv-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/invert-kv/-/invert-kv-1.0.0.tgz";
+        sha1 = "104a8e4aaca6d3d8cd157a8ef8bfab2d7a3ffdb6";
+      };
+    }
+
+    {
+      name = "is-accessor-descriptor-0.1.6.tgz";
+      path = fetchurl {
+        name = "is-accessor-descriptor-0.1.6.tgz";
+        url  = "https://registry.yarnpkg.com/is-accessor-descriptor/-/is-accessor-descriptor-0.1.6.tgz";
+        sha1 = "a9e12cb3ae8d876727eeef3843f8a0897b5c98d6";
+      };
+    }
+
+    {
+      name = "is-accessor-descriptor-1.0.0.tgz";
+      path = fetchurl {
+        name = "is-accessor-descriptor-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-accessor-descriptor/-/is-accessor-descriptor-1.0.0.tgz";
+        sha1 = "169c2f6d3df1f992618072365c9b0ea1f6878656";
+      };
+    }
+
+    {
+      name = "is-binary-path-1.0.1.tgz";
+      path = fetchurl {
+        name = "is-binary-path-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/is-binary-path/-/is-binary-path-1.0.1.tgz";
+        sha1 = "75f16642b480f187a711c814161fd3a4a7655898";
+      };
+    }
+
+    {
+      name = "is-buffer-1.1.6.tgz";
+      path = fetchurl {
+        name = "is-buffer-1.1.6.tgz";
+        url  = "https://registry.yarnpkg.com/is-buffer/-/is-buffer-1.1.6.tgz";
+        sha1 = "efaa2ea9daa0d7ab2ea13a97b2b8ad51fefbe8be";
+      };
+    }
+
+    {
+      name = "is-data-descriptor-0.1.4.tgz";
+      path = fetchurl {
+        name = "is-data-descriptor-0.1.4.tgz";
+        url  = "https://registry.yarnpkg.com/is-data-descriptor/-/is-data-descriptor-0.1.4.tgz";
+        sha1 = "0b5ee648388e2c860282e793f1856fec3f301b56";
+      };
+    }
+
+    {
+      name = "is-data-descriptor-1.0.0.tgz";
+      path = fetchurl {
+        name = "is-data-descriptor-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-data-descriptor/-/is-data-descriptor-1.0.0.tgz";
+        sha1 = "d84876321d0e7add03990406abbbbd36ba9268c7";
+      };
+    }
+
+    {
+      name = "is-descriptor-0.1.6.tgz";
+      path = fetchurl {
+        name = "is-descriptor-0.1.6.tgz";
+        url  = "https://registry.yarnpkg.com/is-descriptor/-/is-descriptor-0.1.6.tgz";
+        sha1 = "366d8240dde487ca51823b1ab9f07a10a78251ca";
+      };
+    }
+
+    {
+      name = "is-descriptor-1.0.2.tgz";
+      path = fetchurl {
+        name = "is-descriptor-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/is-descriptor/-/is-descriptor-1.0.2.tgz";
+        sha1 = "3b159746a66604b04f8c81524ba365c5f14d86ec";
+      };
+    }
+
+    {
+      name = "is-dotfile-1.0.3.tgz";
+      path = fetchurl {
+        name = "is-dotfile-1.0.3.tgz";
+        url  = "https://registry.yarnpkg.com/is-dotfile/-/is-dotfile-1.0.3.tgz";
+        sha1 = "a6a2f32ffd2dfb04f5ca25ecd0f6b83cf798a1e1";
+      };
+    }
+
+    {
+      name = "is-equal-shallow-0.1.3.tgz";
+      path = fetchurl {
+        name = "is-equal-shallow-0.1.3.tgz";
+        url  = "https://registry.yarnpkg.com/is-equal-shallow/-/is-equal-shallow-0.1.3.tgz";
+        sha1 = "2238098fc221de0bcfa5d9eac4c45d638aa1c534";
+      };
+    }
+
+    {
+      name = "is-extendable-0.1.1.tgz";
+      path = fetchurl {
+        name = "is-extendable-0.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/is-extendable/-/is-extendable-0.1.1.tgz";
+        sha1 = "62b110e289a471418e3ec36a617d472e301dfc89";
+      };
+    }
+
+    {
+      name = "is-extendable-1.0.1.tgz";
+      path = fetchurl {
+        name = "is-extendable-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/is-extendable/-/is-extendable-1.0.1.tgz";
+        sha1 = "a7470f9e426733d81bd81e1155264e3a3507cab4";
+      };
+    }
+
+    {
+      name = "is-extglob-1.0.0.tgz";
+      path = fetchurl {
+        name = "is-extglob-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-extglob/-/is-extglob-1.0.0.tgz";
+        sha1 = "ac468177c4943405a092fc8f29760c6ffc6206c0";
+      };
+    }
+
+    {
+      name = "is-extglob-2.1.1.tgz";
+      path = fetchurl {
+        name = "is-extglob-2.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/is-extglob/-/is-extglob-2.1.1.tgz";
+        sha1 = "a88c02535791f02ed37c76a1b9ea9773c833f8c2";
+      };
+    }
+
+    {
+      name = "is-fullwidth-code-point-1.0.0.tgz";
+      path = fetchurl {
+        name = "is-fullwidth-code-point-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-fullwidth-code-point/-/is-fullwidth-code-point-1.0.0.tgz";
+        sha1 = "ef9e31386f031a7f0d643af82fde50c457ef00cb";
+      };
+    }
+
+    {
+      name = "is-fullwidth-code-point-2.0.0.tgz";
+      path = fetchurl {
+        name = "is-fullwidth-code-point-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-fullwidth-code-point/-/is-fullwidth-code-point-2.0.0.tgz";
+        sha1 = "a3b30a5c4f199183167aaab93beefae3ddfb654f";
+      };
+    }
+
+    {
+      name = "is-glob-2.0.1.tgz";
+      path = fetchurl {
+        name = "is-glob-2.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/is-glob/-/is-glob-2.0.1.tgz";
+        sha1 = "d096f926a3ded5600f3fdfd91198cb0888c2d863";
+      };
+    }
+
+    {
+      name = "is-glob-3.1.0.tgz";
+      path = fetchurl {
+        name = "is-glob-3.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-glob/-/is-glob-3.1.0.tgz";
+        sha1 = "7ba5ae24217804ac70707b96922567486cc3e84a";
+      };
+    }
+
+    {
+      name = "is-glob-4.0.0.tgz";
+      path = fetchurl {
+        name = "is-glob-4.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-glob/-/is-glob-4.0.0.tgz";
+        sha1 = "9521c76845cc2610a85203ddf080a958c2ffabc0";
+      };
+    }
+
+    {
+      name = "is-my-ip-valid-1.0.0.tgz";
+      path = fetchurl {
+        name = "is-my-ip-valid-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-my-ip-valid/-/is-my-ip-valid-1.0.0.tgz";
+        sha1 = "7b351b8e8edd4d3995d4d066680e664d94696824";
+      };
+    }
+
+    {
+      name = "is-my-json-valid-2.17.2.tgz";
+      path = fetchurl {
+        name = "is-my-json-valid-2.17.2.tgz";
+        url  = "https://registry.yarnpkg.com/is-my-json-valid/-/is-my-json-valid-2.17.2.tgz";
+        sha1 = "6b2103a288e94ef3de5cf15d29dd85fc4b78d65c";
+      };
+    }
+
+    {
+      name = "is-number-2.1.0.tgz";
+      path = fetchurl {
+        name = "is-number-2.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-number/-/is-number-2.1.0.tgz";
+        sha1 = "01fcbbb393463a548f2f466cce16dece49db908f";
+      };
+    }
+
+    {
+      name = "is-number-3.0.0.tgz";
+      path = fetchurl {
+        name = "is-number-3.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-number/-/is-number-3.0.0.tgz";
+        sha1 = "24fd6201a4782cf50561c810276afc7d12d71195";
+      };
+    }
+
+    {
+      name = "is-number-4.0.0.tgz";
+      path = fetchurl {
+        name = "is-number-4.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-number/-/is-number-4.0.0.tgz";
+        sha1 = "0026e37f5454d73e356dfe6564699867c6a7f0ff";
+      };
+    }
+
+    {
+      name = "is-plain-object-2.0.4.tgz";
+      path = fetchurl {
+        name = "is-plain-object-2.0.4.tgz";
+        url  = "https://registry.yarnpkg.com/is-plain-object/-/is-plain-object-2.0.4.tgz";
+        sha1 = "2c163b3fafb1b606d9d17928f05c2a1c38e07677";
+      };
+    }
+
+    {
+      name = "is-posix-bracket-0.1.1.tgz";
+      path = fetchurl {
+        name = "is-posix-bracket-0.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/is-posix-bracket/-/is-posix-bracket-0.1.1.tgz";
+        sha1 = "3334dc79774368e92f016e6fbc0a88f5cd6e6bc4";
+      };
+    }
+
+    {
+      name = "is-primitive-2.0.0.tgz";
+      path = fetchurl {
+        name = "is-primitive-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-primitive/-/is-primitive-2.0.0.tgz";
+        sha1 = "207bab91638499c07b2adf240a41a87210034575";
+      };
+    }
+
+    {
+      name = "is-property-1.0.2.tgz";
+      path = fetchurl {
+        name = "is-property-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/is-property/-/is-property-1.0.2.tgz";
+        sha1 = "57fe1c4e48474edd65b09911f26b1cd4095dda84";
+      };
+    }
+
+    {
+      name = "is-stream-1.1.0.tgz";
+      path = fetchurl {
+        name = "is-stream-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-stream/-/is-stream-1.1.0.tgz";
+        sha1 = "12d4a3dd4e68e0b79ceb8dbc84173ae80d91ca44";
+      };
+    }
+
+    {
+      name = "is-typedarray-1.0.0.tgz";
+      path = fetchurl {
+        name = "is-typedarray-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/is-typedarray/-/is-typedarray-1.0.0.tgz";
+        sha1 = "e479c80858df0c1b11ddda6940f96011fcda4a9a";
+      };
+    }
+
+    {
+      name = "is-windows-1.0.2.tgz";
+      path = fetchurl {
+        name = "is-windows-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/is-windows/-/is-windows-1.0.2.tgz";
+        sha1 = "d1850eb9791ecd18e6182ce12a30f396634bb19d";
+      };
+    }
+
+    {
+      name = "isarray-1.0.0.tgz";
+      path = fetchurl {
+        name = "isarray-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/isarray/-/isarray-1.0.0.tgz";
+        sha1 = "bb935d48582cba168c06834957a54a3e07124f11";
+      };
+    }
+
+    {
+      name = "isexe-2.0.0.tgz";
+      path = fetchurl {
+        name = "isexe-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/isexe/-/isexe-2.0.0.tgz";
+        sha1 = "e8fbf374dc556ff8947a10dcb0572d633f2cfa10";
+      };
+    }
+
+    {
+      name = "isobject-2.1.0.tgz";
+      path = fetchurl {
+        name = "isobject-2.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/isobject/-/isobject-2.1.0.tgz";
+        sha1 = "f065561096a3f1da2ef46272f815c840d87e0c89";
+      };
+    }
+
+    {
+      name = "isobject-3.0.1.tgz";
+      path = fetchurl {
+        name = "isobject-3.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/isobject/-/isobject-3.0.1.tgz";
+        sha1 = "4e431e92b11a9731636aa1f9c8d1ccbcfdab78df";
+      };
+    }
+
+    {
+      name = "isstream-0.1.2.tgz";
+      path = fetchurl {
+        name = "isstream-0.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/isstream/-/isstream-0.1.2.tgz";
+        sha1 = "47e63f7af55afa6f92e1500e690eb8b8529c099a";
+      };
+    }
+
+    {
+      name = "js-base64-2.4.3.tgz";
+      path = fetchurl {
+        name = "js-base64-2.4.3.tgz";
+        url  = "https://registry.yarnpkg.com/js-base64/-/js-base64-2.4.3.tgz";
+        sha1 = "2e545ec2b0f2957f41356510205214e98fad6582";
+      };
+    }
+
+    {
+      name = "jsbn-0.1.1.tgz";
+      path = fetchurl {
+        name = "jsbn-0.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/jsbn/-/jsbn-0.1.1.tgz";
+        sha1 = "a5e654c2e5a2deb5f201d96cefbca80c0ef2f513";
+      };
+    }
+
+    {
+      name = "json-schema-traverse-0.3.1.tgz";
+      path = fetchurl {
+        name = "json-schema-traverse-0.3.1.tgz";
+        url  = "https://registry.yarnpkg.com/json-schema-traverse/-/json-schema-traverse-0.3.1.tgz";
+        sha1 = "349a6d44c53a51de89b40805c5d5e59b417d3340";
+      };
+    }
+
+    {
+      name = "json-schema-0.2.3.tgz";
+      path = fetchurl {
+        name = "json-schema-0.2.3.tgz";
+        url  = "https://registry.yarnpkg.com/json-schema/-/json-schema-0.2.3.tgz";
+        sha1 = "b480c892e59a2f05954ce727bd3f2a4e882f9e13";
+      };
+    }
+
+    {
+      name = "json-stable-stringify-1.0.1.tgz";
+      path = fetchurl {
+        name = "json-stable-stringify-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/json-stable-stringify/-/json-stable-stringify-1.0.1.tgz";
+        sha1 = "9a759d39c5f2ff503fd5300646ed445f88c4f9af";
+      };
+    }
+
+    {
+      name = "json-stringify-safe-5.0.1.tgz";
+      path = fetchurl {
+        name = "json-stringify-safe-5.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/json-stringify-safe/-/json-stringify-safe-5.0.1.tgz";
+        sha1 = "1296a2d58fd45f19a0f6ce01d65701e2c735b6eb";
+      };
+    }
+
+    {
+      name = "jsonfile-2.4.0.tgz";
+      path = fetchurl {
+        name = "jsonfile-2.4.0.tgz";
+        url  = "http://registry.npmjs.org/jsonfile/-/jsonfile-2.4.0.tgz";
+        sha1 = "3736a2b428b87bbda0cc83b53fa3d633a35c2ae8";
+      };
+    }
+
+    {
+      name = "jsonify-0.0.0.tgz";
+      path = fetchurl {
+        name = "jsonify-0.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/jsonify/-/jsonify-0.0.0.tgz";
+        sha1 = "2c74b6ee41d93ca51b7b5aaee8f503631d252a73";
+      };
+    }
+
+    {
+      name = "jsonpointer-4.0.1.tgz";
+      path = fetchurl {
+        name = "jsonpointer-4.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/jsonpointer/-/jsonpointer-4.0.1.tgz";
+        sha1 = "4fd92cb34e0e9db3c89c8622ecf51f9b978c6cb9";
+      };
+    }
+
+    {
+      name = "jsprim-1.4.1.tgz";
+      path = fetchurl {
+        name = "jsprim-1.4.1.tgz";
+        url  = "https://registry.yarnpkg.com/jsprim/-/jsprim-1.4.1.tgz";
+        sha1 = "313e66bc1e5cc06e438bc1b7499c2e5c56acb6a2";
+      };
+    }
+
+    {
+      name = "kind-of-3.2.2.tgz";
+      path = fetchurl {
+        name = "kind-of-3.2.2.tgz";
+        url  = "https://registry.yarnpkg.com/kind-of/-/kind-of-3.2.2.tgz";
+        sha1 = "31ea21a734bab9bbb0f32466d893aea51e4a3c64";
+      };
+    }
+
+    {
+      name = "kind-of-4.0.0.tgz";
+      path = fetchurl {
+        name = "kind-of-4.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/kind-of/-/kind-of-4.0.0.tgz";
+        sha1 = "20813df3d712928b207378691a45066fae72dd57";
+      };
+    }
+
+    {
+      name = "kind-of-5.1.0.tgz";
+      path = fetchurl {
+        name = "kind-of-5.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/kind-of/-/kind-of-5.1.0.tgz";
+        sha1 = "729c91e2d857b7a419a1f9aa65685c4c33f5845d";
+      };
+    }
+
+    {
+      name = "kind-of-6.0.2.tgz";
+      path = fetchurl {
+        name = "kind-of-6.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/kind-of/-/kind-of-6.0.2.tgz";
+        sha1 = "01146b36a6218e64e58f3a8d66de5d7fc6f6d051";
+      };
+    }
+
+    {
+      name = "klaw-1.3.1.tgz";
+      path = fetchurl {
+        name = "klaw-1.3.1.tgz";
+        url  = "https://registry.yarnpkg.com/klaw/-/klaw-1.3.1.tgz";
+        sha1 = "4088433b46b3b1ba259d78785d8e96f73ba02439";
+      };
+    }
+
+    {
+      name = "lcid-1.0.0.tgz";
+      path = fetchurl {
+        name = "lcid-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/lcid/-/lcid-1.0.0.tgz";
+        sha1 = "308accafa0bc483a3867b4b6f2b9506251d1b835";
+      };
+    }
+
+    {
+      name = "less-plugin-autoprefix-1.5.1.tgz";
+      path = fetchurl {
+        name = "less-plugin-autoprefix-1.5.1.tgz";
+        url  = "https://registry.yarnpkg.com/less-plugin-autoprefix/-/less-plugin-autoprefix-1.5.1.tgz";
+        sha1 = "bca4e5b2e48cac6965a1783142e3b32c3c00ce07";
+      };
+    }
+
+    {
+      name = "less-plugin-clean-css-1.5.1.tgz";
+      path = fetchurl {
+        name = "less-plugin-clean-css-1.5.1.tgz";
+        url  = "https://registry.yarnpkg.com/less-plugin-clean-css/-/less-plugin-clean-css-1.5.1.tgz";
+        sha1 = "cc57af7aa3398957e56decebe63cb60c23429703";
+      };
+    }
+
+    {
+      name = "less-3.0.2.tgz";
+      path = fetchurl {
+        name = "less-3.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/less/-/less-3.0.2.tgz";
+        sha1 = "1bcb9813bb6090c884ac142f02c633bd42931844";
+      };
+    }
+
+    {
+      name = "locate-path-3.0.0.tgz";
+      path = fetchurl {
+        name = "locate-path-3.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/locate-path/-/locate-path-3.0.0.tgz";
+        sha1 = "dbec3b3ab759758071b58fe59fc41871af21400e";
+      };
+    }
+
+    {
+      name = "lodash.debounce-4.0.8.tgz";
+      path = fetchurl {
+        name = "lodash.debounce-4.0.8.tgz";
+        url  = "https://registry.yarnpkg.com/lodash.debounce/-/lodash.debounce-4.0.8.tgz";
+        sha1 = "82d79bff30a67c4005ffd5e2515300ad9ca4d7af";
+      };
+    }
+
+    {
+      name = "lodash-4.13.1.tgz";
+      path = fetchurl {
+        name = "lodash-4.13.1.tgz";
+        url  = "http://registry.npmjs.org/lodash/-/lodash-4.13.1.tgz";
+        sha1 = "83e4b10913f48496d4d16fec4a560af2ee744b68";
+      };
+    }
+
+    {
+      name = "lodash-4.14.2.tgz";
+      path = fetchurl {
+        name = "lodash-4.14.2.tgz";
+        url  = "http://registry.npmjs.org/lodash/-/lodash-4.14.2.tgz";
+        sha1 = "bbccce6373a400fbfd0a8c67ca42f6d1ef416432";
+      };
+    }
+
+    {
+      name = "lodash-4.17.10.tgz";
+      path = fetchurl {
+        name = "lodash-4.17.10.tgz";
+        url  = "https://registry.yarnpkg.com/lodash/-/lodash-4.17.10.tgz";
+        sha1 = "1b7793cf7259ea38fb3661d4d38b3260af8ae4e7";
+      };
+    }
+
+    {
+      name = "lru-cache-4.1.3.tgz";
+      path = fetchurl {
+        name = "lru-cache-4.1.3.tgz";
+        url  = "https://registry.yarnpkg.com/lru-cache/-/lru-cache-4.1.3.tgz";
+        sha1 = "a1175cf3496dfc8436c156c334b4955992bce69c";
+      };
+    }
+
+    {
+      name = "map-cache-0.2.2.tgz";
+      path = fetchurl {
+        name = "map-cache-0.2.2.tgz";
+        url  = "https://registry.yarnpkg.com/map-cache/-/map-cache-0.2.2.tgz";
+        sha1 = "c32abd0bd6525d9b051645bb4f26ac5dc98a0dbf";
+      };
+    }
+
+    {
+      name = "map-visit-1.0.0.tgz";
+      path = fetchurl {
+        name = "map-visit-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/map-visit/-/map-visit-1.0.0.tgz";
+        sha1 = "ecdca8f13144e660f1b5bd41f12f3479d98dfb8f";
+      };
+    }
+
+    {
+      name = "math-random-1.0.1.tgz";
+      path = fetchurl {
+        name = "math-random-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/math-random/-/math-random-1.0.1.tgz";
+        sha1 = "8b3aac588b8a66e4975e3cdea67f7bb329601fac";
+      };
+    }
+
+    {
+      name = "mem-1.1.0.tgz";
+      path = fetchurl {
+        name = "mem-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/mem/-/mem-1.1.0.tgz";
+        sha1 = "5edd52b485ca1d900fe64895505399a0dfa45f76";
+      };
+    }
+
+    {
+      name = "micromatch-2.3.11.tgz";
+      path = fetchurl {
+        name = "micromatch-2.3.11.tgz";
+        url  = "https://registry.yarnpkg.com/micromatch/-/micromatch-2.3.11.tgz";
+        sha1 = "86677c97d1720b363431d04d0d15293bd38c1565";
+      };
+    }
+
+    {
+      name = "micromatch-3.1.10.tgz";
+      path = fetchurl {
+        name = "micromatch-3.1.10.tgz";
+        url  = "https://registry.yarnpkg.com/micromatch/-/micromatch-3.1.10.tgz";
+        sha1 = "70859bc95c9840952f359a068a3fc49f9ecfac23";
+      };
+    }
+
+    {
+      name = "mime-db-1.33.0.tgz";
+      path = fetchurl {
+        name = "mime-db-1.33.0.tgz";
+        url  = "https://registry.yarnpkg.com/mime-db/-/mime-db-1.33.0.tgz";
+        sha1 = "a3492050a5cb9b63450541e39d9788d2272783db";
+      };
+    }
+
+    {
+      name = "mime-db-1.36.0.tgz";
+      path = fetchurl {
+        name = "mime-db-1.36.0.tgz";
+        url  = "https://registry.yarnpkg.com/mime-db/-/mime-db-1.36.0.tgz";
+        sha1 = "5020478db3c7fe93aad7bbcc4dcf869c43363397";
+      };
+    }
+
+    {
+      name = "mime-types-2.1.18.tgz";
+      path = fetchurl {
+        name = "mime-types-2.1.18.tgz";
+        url  = "https://registry.yarnpkg.com/mime-types/-/mime-types-2.1.18.tgz";
+        sha1 = "6f323f60a83d11146f831ff11fd66e2fe5503bb8";
+      };
+    }
+
+    {
+      name = "mime-types-2.1.20.tgz";
+      path = fetchurl {
+        name = "mime-types-2.1.20.tgz";
+        url  = "https://registry.yarnpkg.com/mime-types/-/mime-types-2.1.20.tgz";
+        sha1 = "930cb719d571e903738520f8470911548ca2cc19";
+      };
+    }
+
+    {
+      name = "mime-1.6.0.tgz";
+      path = fetchurl {
+        name = "mime-1.6.0.tgz";
+        url  = "https://registry.yarnpkg.com/mime/-/mime-1.6.0.tgz";
+        sha1 = "32cd9e5c64553bd58d19a568af452acff04981b1";
+      };
+    }
+
+    {
+      name = "mimic-fn-1.2.0.tgz";
+      path = fetchurl {
+        name = "mimic-fn-1.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/mimic-fn/-/mimic-fn-1.2.0.tgz";
+        sha1 = "820c86a39334640e99516928bd03fca88057d022";
+      };
+    }
+
+    {
+      name = "minimatch-3.0.4.tgz";
+      path = fetchurl {
+        name = "minimatch-3.0.4.tgz";
+        url  = "https://registry.yarnpkg.com/minimatch/-/minimatch-3.0.4.tgz";
+        sha1 = "5166e286457f03306064be5497e8dbb0c3d32083";
+      };
+    }
+
+    {
+      name = "minimist-0.0.8.tgz";
+      path = fetchurl {
+        name = "minimist-0.0.8.tgz";
+        url  = "https://registry.yarnpkg.com/minimist/-/minimist-0.0.8.tgz";
+        sha1 = "857fcabfc3397d2625b8228262e86aa7a011b05d";
+      };
+    }
+
+    {
+      name = "minimist-1.2.0.tgz";
+      path = fetchurl {
+        name = "minimist-1.2.0.tgz";
+        url  = "http://registry.npmjs.org/minimist/-/minimist-1.2.0.tgz";
+        sha1 = "a35008b20f41383eec1fb914f4cd5df79a264284";
+      };
+    }
+
+    {
+      name = "minipass-2.3.4.tgz";
+      path = fetchurl {
+        name = "minipass-2.3.4.tgz";
+        url  = "https://registry.yarnpkg.com/minipass/-/minipass-2.3.4.tgz";
+        sha1 = "4768d7605ed6194d6d576169b9e12ef71e9d9957";
+      };
+    }
+
+    {
+      name = "minizlib-1.1.0.tgz";
+      path = fetchurl {
+        name = "minizlib-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/minizlib/-/minizlib-1.1.0.tgz";
+        sha1 = "11e13658ce46bc3a70a267aac58359d1e0c29ceb";
+      };
+    }
+
+    {
+      name = "mixin-deep-1.3.1.tgz";
+      path = fetchurl {
+        name = "mixin-deep-1.3.1.tgz";
+        url  = "https://registry.yarnpkg.com/mixin-deep/-/mixin-deep-1.3.1.tgz";
+        sha1 = "a49e7268dce1a0d9698e45326c5626df3543d0fe";
+      };
+    }
+
+    {
+      name = "mkdirp-0.5.1.tgz";
+      path = fetchurl {
+        name = "mkdirp-0.5.1.tgz";
+        url  = "https://registry.yarnpkg.com/mkdirp/-/mkdirp-0.5.1.tgz";
+        sha1 = "30057438eac6cf7f8c4767f38648d6697d75c903";
+      };
+    }
+
+    {
+      name = "ms-2.0.0.tgz";
+      path = fetchurl {
+        name = "ms-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/ms/-/ms-2.0.0.tgz";
+        sha1 = "5608aeadfc00be6c2901df5f9861788de0d597c8";
+      };
+    }
+
+    {
+      name = "murmur-hash-js-1.0.0.tgz";
+      path = fetchurl {
+        name = "murmur-hash-js-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/murmur-hash-js/-/murmur-hash-js-1.0.0.tgz";
+        sha1 = "5041049269c96633c866386960b2f4289e75e5b0";
+      };
+    }
+
+    {
+      name = "mustache-2.3.2.tgz";
+      path = fetchurl {
+        name = "mustache-2.3.2.tgz";
+        url  = "https://registry.yarnpkg.com/mustache/-/mustache-2.3.2.tgz";
+        sha1 = "a6d4d9c3f91d13359ab889a812954f9230a3d0c5";
+      };
+    }
+
+    {
+      name = "nan-2.11.0.tgz";
+      path = fetchurl {
+        name = "nan-2.11.0.tgz";
+        url  = "https://registry.yarnpkg.com/nan/-/nan-2.11.0.tgz";
+        sha1 = "574e360e4d954ab16966ec102c0c049fd961a099";
+      };
+    }
+
+    {
+      name = "nanomatch-1.2.13.tgz";
+      path = fetchurl {
+        name = "nanomatch-1.2.13.tgz";
+        url  = "https://registry.yarnpkg.com/nanomatch/-/nanomatch-1.2.13.tgz";
+        sha1 = "b87a8aa4fc0de8fe6be88895b38983ff265bd119";
+      };
+    }
+
+    {
+      name = "needle-2.2.3.tgz";
+      path = fetchurl {
+        name = "needle-2.2.3.tgz";
+        url  = "https://registry.yarnpkg.com/needle/-/needle-2.2.3.tgz";
+        sha1 = "c1b04da378cd634d8befe2de965dc2cfb0fd65ca";
+      };
+    }
+
+    {
+      name = "node-elm-compiler-4.3.3.tgz";
+      path = fetchurl {
+        name = "node-elm-compiler-4.3.3.tgz";
+        url  = "https://registry.yarnpkg.com/node-elm-compiler/-/node-elm-compiler-4.3.3.tgz";
+        sha1 = "44e48e8679876bf2f5bd8820dd15734ff3a28caf";
+      };
+    }
+
+    {
+      name = "node-pre-gyp-0.10.3.tgz";
+      path = fetchurl {
+        name = "node-pre-gyp-0.10.3.tgz";
+        url  = "https://registry.yarnpkg.com/node-pre-gyp/-/node-pre-gyp-0.10.3.tgz";
+        sha1 = "3070040716afdc778747b61b6887bf78880b80fc";
+      };
+    }
+
+    {
+      name = "node-pre-gyp-0.6.39.tgz";
+      path = fetchurl {
+        name = "node-pre-gyp-0.6.39.tgz";
+        url  = "https://registry.yarnpkg.com/node-pre-gyp/-/node-pre-gyp-0.6.39.tgz";
+        sha1 = "c00e96860b23c0e1420ac7befc5044e1d78d8649";
+      };
+    }
+
+    {
+      name = "node-uuid-1.4.8.tgz";
+      path = fetchurl {
+        name = "node-uuid-1.4.8.tgz";
+        url  = "https://registry.yarnpkg.com/node-uuid/-/node-uuid-1.4.8.tgz";
+        sha1 = "b040eb0923968afabf8d32fb1f17f1167fdab907";
+      };
+    }
+
+    {
+      name = "nopt-4.0.1.tgz";
+      path = fetchurl {
+        name = "nopt-4.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/nopt/-/nopt-4.0.1.tgz";
+        sha1 = "d0d4685afd5415193c8c7505602d0d17cd64474d";
+      };
+    }
+
+    {
+      name = "normalize-path-2.1.1.tgz";
+      path = fetchurl {
+        name = "normalize-path-2.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/normalize-path/-/normalize-path-2.1.1.tgz";
+        sha1 = "1ab28b556e198363a8c1a6f7e6fa20137fe6aed9";
+      };
+    }
+
+    {
+      name = "normalize-range-0.1.2.tgz";
+      path = fetchurl {
+        name = "normalize-range-0.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/normalize-range/-/normalize-range-0.1.2.tgz";
+        sha1 = "2d10c06bdfd312ea9777695a4d28439456b75942";
+      };
+    }
+
+    {
+      name = "npm-bundled-1.0.5.tgz";
+      path = fetchurl {
+        name = "npm-bundled-1.0.5.tgz";
+        url  = "https://registry.yarnpkg.com/npm-bundled/-/npm-bundled-1.0.5.tgz";
+        sha1 = "3c1732b7ba936b3a10325aef616467c0ccbcc979";
+      };
+    }
+
+    {
+      name = "npm-packlist-1.1.11.tgz";
+      path = fetchurl {
+        name = "npm-packlist-1.1.11.tgz";
+        url  = "https://registry.yarnpkg.com/npm-packlist/-/npm-packlist-1.1.11.tgz";
+        sha1 = "84e8c683cbe7867d34b1d357d893ce29e28a02de";
+      };
+    }
+
+    {
+      name = "npm-run-path-2.0.2.tgz";
+      path = fetchurl {
+        name = "npm-run-path-2.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/npm-run-path/-/npm-run-path-2.0.2.tgz";
+        sha1 = "35a9232dfa35d7067b4cb2ddf2357b1871536c5f";
+      };
+    }
+
+    {
+      name = "npmlog-4.1.2.tgz";
+      path = fetchurl {
+        name = "npmlog-4.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/npmlog/-/npmlog-4.1.2.tgz";
+        sha1 = "08a7f2a8bf734604779a9efa4ad5cc717abb954b";
+      };
+    }
+
+    {
+      name = "num2fraction-1.2.2.tgz";
+      path = fetchurl {
+        name = "num2fraction-1.2.2.tgz";
+        url  = "https://registry.yarnpkg.com/num2fraction/-/num2fraction-1.2.2.tgz";
+        sha1 = "6f682b6a027a4e9ddfa4564cd2589d1d4e669ede";
+      };
+    }
+
+    {
+      name = "number-is-nan-1.0.1.tgz";
+      path = fetchurl {
+        name = "number-is-nan-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/number-is-nan/-/number-is-nan-1.0.1.tgz";
+        sha1 = "097b602b53422a522c1afb8790318336941a011d";
+      };
+    }
+
+    {
+      name = "oauth-sign-0.8.2.tgz";
+      path = fetchurl {
+        name = "oauth-sign-0.8.2.tgz";
+        url  = "https://registry.yarnpkg.com/oauth-sign/-/oauth-sign-0.8.2.tgz";
+        sha1 = "46a6ab7f0aead8deae9ec0565780b7d4efeb9d43";
+      };
+    }
+
+    {
+      name = "oauth-sign-0.9.0.tgz";
+      path = fetchurl {
+        name = "oauth-sign-0.9.0.tgz";
+        url  = "https://registry.yarnpkg.com/oauth-sign/-/oauth-sign-0.9.0.tgz";
+        sha1 = "47a7b016baa68b5fa0ecf3dee08a85c679ac6455";
+      };
+    }
+
+    {
+      name = "object-assign-4.1.1.tgz";
+      path = fetchurl {
+        name = "object-assign-4.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/object-assign/-/object-assign-4.1.1.tgz";
+        sha1 = "2109adc7965887cfc05cbbd442cac8bfbb360863";
+      };
+    }
+
+    {
+      name = "object-copy-0.1.0.tgz";
+      path = fetchurl {
+        name = "object-copy-0.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/object-copy/-/object-copy-0.1.0.tgz";
+        sha1 = "7e7d858b781bd7c991a41ba975ed3812754e998c";
+      };
+    }
+
+    {
+      name = "object-visit-1.0.1.tgz";
+      path = fetchurl {
+        name = "object-visit-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/object-visit/-/object-visit-1.0.1.tgz";
+        sha1 = "f79c4493af0c5377b59fe39d395e41042dd045bb";
+      };
+    }
+
+    {
+      name = "object.omit-2.0.1.tgz";
+      path = fetchurl {
+        name = "object.omit-2.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/object.omit/-/object.omit-2.0.1.tgz";
+        sha1 = "1a9c744829f39dbb858c76ca3579ae2a54ebd1fa";
+      };
+    }
+
+    {
+      name = "object.pick-1.3.0.tgz";
+      path = fetchurl {
+        name = "object.pick-1.3.0.tgz";
+        url  = "https://registry.yarnpkg.com/object.pick/-/object.pick-1.3.0.tgz";
+        sha1 = "87a10ac4c1694bd2e1cbf53591a66141fb5dd747";
+      };
+    }
+
+    {
+      name = "once-1.4.0.tgz";
+      path = fetchurl {
+        name = "once-1.4.0.tgz";
+        url  = "https://registry.yarnpkg.com/once/-/once-1.4.0.tgz";
+        sha1 = "583b1aa775961d4b113ac17d9c50baef9dd76bd1";
+      };
+    }
+
+    {
+      name = "os-homedir-1.0.2.tgz";
+      path = fetchurl {
+        name = "os-homedir-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/os-homedir/-/os-homedir-1.0.2.tgz";
+        sha1 = "ffbc4988336e0e833de0c168c7ef152121aa7fb3";
+      };
+    }
+
+    {
+      name = "os-locale-2.1.0.tgz";
+      path = fetchurl {
+        name = "os-locale-2.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/os-locale/-/os-locale-2.1.0.tgz";
+        sha1 = "42bc2900a6b5b8bd17376c8e882b65afccf24bf2";
+      };
+    }
+
+    {
+      name = "os-tmpdir-1.0.2.tgz";
+      path = fetchurl {
+        name = "os-tmpdir-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/os-tmpdir/-/os-tmpdir-1.0.2.tgz";
+        sha1 = "bbe67406c79aa85c5cfec766fe5734555dfa1274";
+      };
+    }
+
+    {
+      name = "osenv-0.1.5.tgz";
+      path = fetchurl {
+        name = "osenv-0.1.5.tgz";
+        url  = "https://registry.yarnpkg.com/osenv/-/osenv-0.1.5.tgz";
+        sha1 = "85cdfafaeb28e8677f416e287592b5f3f49ea410";
+      };
+    }
+
+    {
+      name = "p-finally-1.0.0.tgz";
+      path = fetchurl {
+        name = "p-finally-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/p-finally/-/p-finally-1.0.0.tgz";
+        sha1 = "3fbcfb15b899a44123b34b6dcc18b724336a2cae";
+      };
+    }
+
+    {
+      name = "p-limit-2.0.0.tgz";
+      path = fetchurl {
+        name = "p-limit-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/p-limit/-/p-limit-2.0.0.tgz";
+        sha1 = "e624ed54ee8c460a778b3c9f3670496ff8a57aec";
+      };
+    }
+
+    {
+      name = "p-locate-3.0.0.tgz";
+      path = fetchurl {
+        name = "p-locate-3.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/p-locate/-/p-locate-3.0.0.tgz";
+        sha1 = "322d69a05c0264b25997d9f40cd8a891ab0064a4";
+      };
+    }
+
+    {
+      name = "p-try-2.0.0.tgz";
+      path = fetchurl {
+        name = "p-try-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/p-try/-/p-try-2.0.0.tgz";
+        sha1 = "85080bb87c64688fa47996fe8f7dfbe8211760b1";
+      };
+    }
+
+    {
+      name = "parse-glob-3.0.4.tgz";
+      path = fetchurl {
+        name = "parse-glob-3.0.4.tgz";
+        url  = "https://registry.yarnpkg.com/parse-glob/-/parse-glob-3.0.4.tgz";
+        sha1 = "b2c376cfb11f35513badd173ef0bb6e3a388391c";
+      };
+    }
+
+    {
+      name = "pascalcase-0.1.1.tgz";
+      path = fetchurl {
+        name = "pascalcase-0.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/pascalcase/-/pascalcase-0.1.1.tgz";
+        sha1 = "b363e55e8006ca6fe21784d2db22bd15d7917f14";
+      };
+    }
+
+    {
+      name = "path-dirname-1.0.2.tgz";
+      path = fetchurl {
+        name = "path-dirname-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/path-dirname/-/path-dirname-1.0.2.tgz";
+        sha1 = "cc33d24d525e099a5388c0336c6e32b9160609e0";
+      };
+    }
+
+    {
+      name = "path-exists-3.0.0.tgz";
+      path = fetchurl {
+        name = "path-exists-3.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/path-exists/-/path-exists-3.0.0.tgz";
+        sha1 = "ce0ebeaa5f78cb18925ea7d810d7b59b010fd515";
+      };
+    }
+
+    {
+      name = "path-is-absolute-1.0.1.tgz";
+      path = fetchurl {
+        name = "path-is-absolute-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/path-is-absolute/-/path-is-absolute-1.0.1.tgz";
+        sha1 = "174b9268735534ffbc7ace6bf53a5a9e1b5c5f5f";
+      };
+    }
+
+    {
+      name = "path-key-2.0.1.tgz";
+      path = fetchurl {
+        name = "path-key-2.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/path-key/-/path-key-2.0.1.tgz";
+        sha1 = "411cadb574c5a140d3a4b1910d40d80cc9f40b40";
+      };
+    }
+
+    {
+      name = "performance-now-0.2.0.tgz";
+      path = fetchurl {
+        name = "performance-now-0.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/performance-now/-/performance-now-0.2.0.tgz";
+        sha1 = "33ef30c5c77d4ea21c5a53869d91b56d8f2555e5";
+      };
+    }
+
+    {
+      name = "performance-now-2.1.0.tgz";
+      path = fetchurl {
+        name = "performance-now-2.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/performance-now/-/performance-now-2.1.0.tgz";
+        sha1 = "6309f4e0e5fa913ec1c69307ae364b4b377c9e7b";
+      };
+    }
+
+    {
+      name = "pinkie-promise-2.0.1.tgz";
+      path = fetchurl {
+        name = "pinkie-promise-2.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/pinkie-promise/-/pinkie-promise-2.0.1.tgz";
+        sha1 = "2135d6dfa7a358c069ac9b178776288228450ffa";
+      };
+    }
+
+    {
+      name = "pinkie-2.0.4.tgz";
+      path = fetchurl {
+        name = "pinkie-2.0.4.tgz";
+        url  = "https://registry.yarnpkg.com/pinkie/-/pinkie-2.0.4.tgz";
+        sha1 = "72556b80cfa0d48a974e80e77248e80ed4f7f870";
+      };
+    }
+
+    {
+      name = "posix-character-classes-0.1.1.tgz";
+      path = fetchurl {
+        name = "posix-character-classes-0.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/posix-character-classes/-/posix-character-classes-0.1.1.tgz";
+        sha1 = "01eac0fe3b5af71a2a6c02feabb8c1fef7e00eab";
+      };
+    }
+
+    {
+      name = "postcss-value-parser-3.3.0.tgz";
+      path = fetchurl {
+        name = "postcss-value-parser-3.3.0.tgz";
+        url  = "https://registry.yarnpkg.com/postcss-value-parser/-/postcss-value-parser-3.3.0.tgz";
+        sha1 = "87f38f9f18f774a4ab4c8a232f5c5ce8872a9d15";
+      };
+    }
+
+    {
+      name = "postcss-5.2.18.tgz";
+      path = fetchurl {
+        name = "postcss-5.2.18.tgz";
+        url  = "https://registry.yarnpkg.com/postcss/-/postcss-5.2.18.tgz";
+        sha1 = "badfa1497d46244f6390f58b319830d9107853c5";
+      };
+    }
+
+    {
+      name = "preserve-0.2.0.tgz";
+      path = fetchurl {
+        name = "preserve-0.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/preserve/-/preserve-0.2.0.tgz";
+        sha1 = "815ed1f6ebc65926f865b310c0713bcb3315ce4b";
+      };
+    }
+
+    {
+      name = "process-nextick-args-1.0.7.tgz";
+      path = fetchurl {
+        name = "process-nextick-args-1.0.7.tgz";
+        url  = "https://registry.yarnpkg.com/process-nextick-args/-/process-nextick-args-1.0.7.tgz";
+        sha1 = "150e20b756590ad3f91093f25a4f2ad8bff30ba3";
+      };
+    }
+
+    {
+      name = "process-nextick-args-2.0.0.tgz";
+      path = fetchurl {
+        name = "process-nextick-args-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/process-nextick-args/-/process-nextick-args-2.0.0.tgz";
+        sha1 = "a37d732f4271b4ab1ad070d35508e8290788ffaa";
+      };
+    }
+
+    {
+      name = "promise-7.1.1.tgz";
+      path = fetchurl {
+        name = "promise-7.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/promise/-/promise-7.1.1.tgz";
+        sha1 = "489654c692616b8aa55b0724fa809bb7db49c5bf";
+      };
+    }
+
+    {
+      name = "promise-7.3.1.tgz";
+      path = fetchurl {
+        name = "promise-7.3.1.tgz";
+        url  = "https://registry.yarnpkg.com/promise/-/promise-7.3.1.tgz";
+        sha1 = "064b72602b18f90f29192b8b1bc418ffd1ebd3bf";
+      };
+    }
+
+    {
+      name = "prr-1.0.1.tgz";
+      path = fetchurl {
+        name = "prr-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/prr/-/prr-1.0.1.tgz";
+        sha1 = "d3fc114ba06995a45ec6893f484ceb1d78f5f476";
+      };
+    }
+
+    {
+      name = "pseudomap-1.0.2.tgz";
+      path = fetchurl {
+        name = "pseudomap-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/pseudomap/-/pseudomap-1.0.2.tgz";
+        sha1 = "f052a28da70e618917ef0a8ac34c1ae5a68286b3";
+      };
+    }
+
+    {
+      name = "psl-1.1.29.tgz";
+      path = fetchurl {
+        name = "psl-1.1.29.tgz";
+        url  = "https://registry.yarnpkg.com/psl/-/psl-1.1.29.tgz";
+        sha1 = "60f580d360170bb722a797cc704411e6da850c67";
+      };
+    }
+
+    {
+      name = "punycode-1.4.1.tgz";
+      path = fetchurl {
+        name = "punycode-1.4.1.tgz";
+        url  = "https://registry.yarnpkg.com/punycode/-/punycode-1.4.1.tgz";
+        sha1 = "c0d5a63b2718800ad8e1eb0fa5269c84dd41845e";
+      };
+    }
+
+    {
+      name = "qs-6.2.3.tgz";
+      path = fetchurl {
+        name = "qs-6.2.3.tgz";
+        url  = "https://registry.yarnpkg.com/qs/-/qs-6.2.3.tgz";
+        sha1 = "1cfcb25c10a9b2b483053ff39f5dfc9233908cfe";
+      };
+    }
+
+    {
+      name = "qs-6.3.2.tgz";
+      path = fetchurl {
+        name = "qs-6.3.2.tgz";
+        url  = "https://registry.yarnpkg.com/qs/-/qs-6.3.2.tgz";
+        sha1 = "e75bd5f6e268122a2a0e0bda630b2550c166502c";
+      };
+    }
+
+    {
+      name = "qs-6.4.0.tgz";
+      path = fetchurl {
+        name = "qs-6.4.0.tgz";
+        url  = "https://registry.yarnpkg.com/qs/-/qs-6.4.0.tgz";
+        sha1 = "13e26d28ad6b0ffaa91312cd3bf708ed351e7233";
+      };
+    }
+
+    {
+      name = "qs-6.5.1.tgz";
+      path = fetchurl {
+        name = "qs-6.5.1.tgz";
+        url  = "https://registry.yarnpkg.com/qs/-/qs-6.5.1.tgz";
+        sha1 = "349cdf6eef89ec45c12d7d5eb3fc0c870343a6d8";
+      };
+    }
+
+    {
+      name = "qs-6.5.2.tgz";
+      path = fetchurl {
+        name = "qs-6.5.2.tgz";
+        url  = "https://registry.yarnpkg.com/qs/-/qs-6.5.2.tgz";
+        sha1 = "cb3ae806e8740444584ef154ce8ee98d403f3e36";
+      };
+    }
+
+    {
+      name = "randomatic-3.1.0.tgz";
+      path = fetchurl {
+        name = "randomatic-3.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/randomatic/-/randomatic-3.1.0.tgz";
+        sha1 = "36f2ca708e9e567f5ed2ec01949026d50aa10116";
+      };
+    }
+
+    {
+      name = "rc-1.2.8.tgz";
+      path = fetchurl {
+        name = "rc-1.2.8.tgz";
+        url  = "https://registry.yarnpkg.com/rc/-/rc-1.2.8.tgz";
+        sha1 = "cd924bf5200a075b83c188cd6b9e211b7fc0d3ed";
+      };
+    }
+
+    {
+      name = "readable-stream-2.3.6.tgz";
+      path = fetchurl {
+        name = "readable-stream-2.3.6.tgz";
+        url  = "http://registry.npmjs.org/readable-stream/-/readable-stream-2.3.6.tgz";
+        sha1 = "b11c27d88b8ff1fbe070643cf94b0c79ae1b0aaf";
+      };
+    }
+
+    {
+      name = "readable-stream-2.0.6.tgz";
+      path = fetchurl {
+        name = "readable-stream-2.0.6.tgz";
+        url  = "https://registry.yarnpkg.com/readable-stream/-/readable-stream-2.0.6.tgz";
+        sha1 = "8f90341e68a53ccc928788dacfcd11b36eb9b78e";
+      };
+    }
+
+    {
+      name = "readdirp-2.2.1.tgz";
+      path = fetchurl {
+        name = "readdirp-2.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/readdirp/-/readdirp-2.2.1.tgz";
+        sha1 = "0e87622a3325aa33e892285caf8b4e846529a525";
+      };
+    }
+
+    {
+      name = "regex-cache-0.4.4.tgz";
+      path = fetchurl {
+        name = "regex-cache-0.4.4.tgz";
+        url  = "https://registry.yarnpkg.com/regex-cache/-/regex-cache-0.4.4.tgz";
+        sha1 = "75bdc58a2a1496cec48a12835bc54c8d562336dd";
+      };
+    }
+
+    {
+      name = "regex-not-1.0.2.tgz";
+      path = fetchurl {
+        name = "regex-not-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/regex-not/-/regex-not-1.0.2.tgz";
+        sha1 = "1f4ece27e00b0b65e0247a6810e6a85d83a5752c";
+      };
+    }
+
+    {
+      name = "remove-trailing-separator-1.1.0.tgz";
+      path = fetchurl {
+        name = "remove-trailing-separator-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/remove-trailing-separator/-/remove-trailing-separator-1.1.0.tgz";
+        sha1 = "c24bce2a283adad5bc3f58e0d48249b92379d8ef";
+      };
+    }
+
+    {
+      name = "repeat-element-1.1.3.tgz";
+      path = fetchurl {
+        name = "repeat-element-1.1.3.tgz";
+        url  = "https://registry.yarnpkg.com/repeat-element/-/repeat-element-1.1.3.tgz";
+        sha1 = "782e0d825c0c5a3bb39731f84efee6b742e6b1ce";
+      };
+    }
+
+    {
+      name = "repeat-string-1.6.1.tgz";
+      path = fetchurl {
+        name = "repeat-string-1.6.1.tgz";
+        url  = "https://registry.yarnpkg.com/repeat-string/-/repeat-string-1.6.1.tgz";
+        sha1 = "8dcae470e1c88abc2d600fff4a776286da75e637";
+      };
+    }
+
+    {
+      name = "request-promise-core-1.1.1.tgz";
+      path = fetchurl {
+        name = "request-promise-core-1.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/request-promise-core/-/request-promise-core-1.1.1.tgz";
+        sha1 = "3eee00b2c5aa83239cfb04c5700da36f81cd08b6";
+      };
+    }
+
+    {
+      name = "request-promise-4.2.2.tgz";
+      path = fetchurl {
+        name = "request-promise-4.2.2.tgz";
+        url  = "https://registry.yarnpkg.com/request-promise/-/request-promise-4.2.2.tgz";
+        sha1 = "d1ea46d654a6ee4f8ee6a4fea1018c22911904b4";
+      };
+    }
+
+    {
+      name = "request-2.74.0.tgz";
+      path = fetchurl {
+        name = "request-2.74.0.tgz";
+        url  = "https://registry.yarnpkg.com/request/-/request-2.74.0.tgz";
+        sha1 = "7693ca768bbb0ea5c8ce08c084a45efa05b892ab";
+      };
+    }
+
+    {
+      name = "request-2.79.0.tgz";
+      path = fetchurl {
+        name = "request-2.79.0.tgz";
+        url  = "http://registry.npmjs.org/request/-/request-2.79.0.tgz";
+        sha1 = "4dfe5bf6be8b8cdc37fcf93e04b65577722710de";
+      };
+    }
+
+    {
+      name = "request-2.81.0.tgz";
+      path = fetchurl {
+        name = "request-2.81.0.tgz";
+        url  = "https://registry.yarnpkg.com/request/-/request-2.81.0.tgz";
+        sha1 = "c6928946a0e06c5f8d6f8a9333469ffda46298a0";
+      };
+    }
+
+    {
+      name = "request-2.85.0.tgz";
+      path = fetchurl {
+        name = "request-2.85.0.tgz";
+        url  = "https://registry.yarnpkg.com/request/-/request-2.85.0.tgz";
+        sha1 = "5a03615a47c61420b3eb99b7dba204f83603e1fa";
+      };
+    }
+
+    {
+      name = "request-2.88.0.tgz";
+      path = fetchurl {
+        name = "request-2.88.0.tgz";
+        url  = "https://registry.yarnpkg.com/request/-/request-2.88.0.tgz";
+        sha1 = "9c2fca4f7d35b592efe57c7f0a55e81052124fef";
+      };
+    }
+
+    {
+      name = "require-directory-2.1.1.tgz";
+      path = fetchurl {
+        name = "require-directory-2.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/require-directory/-/require-directory-2.1.1.tgz";
+        sha1 = "8c64ad5fd30dab1c976e2344ffe7f792a6a6df42";
+      };
+    }
+
+    {
+      name = "require-main-filename-1.0.1.tgz";
+      path = fetchurl {
+        name = "require-main-filename-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/require-main-filename/-/require-main-filename-1.0.1.tgz";
+        sha1 = "97f717b69d48784f5f526a6c5aa8ffdda055a4d1";
+      };
+    }
+
+    {
+      name = "resolve-url-0.2.1.tgz";
+      path = fetchurl {
+        name = "resolve-url-0.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/resolve-url/-/resolve-url-0.2.1.tgz";
+        sha1 = "2c637fe77c893afd2a663fe21aa9080068e2052a";
+      };
+    }
+
+    {
+      name = "ret-0.1.15.tgz";
+      path = fetchurl {
+        name = "ret-0.1.15.tgz";
+        url  = "https://registry.yarnpkg.com/ret/-/ret-0.1.15.tgz";
+        sha1 = "b8a4825d5bdb1fc3f6f53c2bc33f81388681c7bc";
+      };
+    }
+
+    {
+      name = "rimraf-2.6.2.tgz";
+      path = fetchurl {
+        name = "rimraf-2.6.2.tgz";
+        url  = "https://registry.yarnpkg.com/rimraf/-/rimraf-2.6.2.tgz";
+        sha1 = "2ed8150d24a16ea8651e6d6ef0f47c4158ce7a36";
+      };
+    }
+
+    {
+      name = "rimraf-2.2.8.tgz";
+      path = fetchurl {
+        name = "rimraf-2.2.8.tgz";
+        url  = "http://registry.npmjs.org/rimraf/-/rimraf-2.2.8.tgz";
+        sha1 = "e439be2aaee327321952730f99a8929e4fc50582";
+      };
+    }
+
+    {
+      name = "safe-buffer-5.1.2.tgz";
+      path = fetchurl {
+        name = "safe-buffer-5.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/safe-buffer/-/safe-buffer-5.1.2.tgz";
+        sha1 = "991ec69d296e0313747d59bdfd2b745c35f8828d";
+      };
+    }
+
+    {
+      name = "safe-regex-1.1.0.tgz";
+      path = fetchurl {
+        name = "safe-regex-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/safe-regex/-/safe-regex-1.1.0.tgz";
+        sha1 = "40a3669f3b077d1e943d44629e157dd48023bf2e";
+      };
+    }
+
+    {
+      name = "safer-buffer-2.1.2.tgz";
+      path = fetchurl {
+        name = "safer-buffer-2.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/safer-buffer/-/safer-buffer-2.1.2.tgz";
+        sha1 = "44fa161b0187b9549dd84bb91802f9bd8385cd6a";
+      };
+    }
+
+    {
+      name = "sax-1.2.4.tgz";
+      path = fetchurl {
+        name = "sax-1.2.4.tgz";
+        url  = "https://registry.yarnpkg.com/sax/-/sax-1.2.4.tgz";
+        sha1 = "2816234e2378bddc4e5354fab5caa895df7100d9";
+      };
+    }
+
+    {
+      name = "semver-5.5.1.tgz";
+      path = fetchurl {
+        name = "semver-5.5.1.tgz";
+        url  = "https://registry.yarnpkg.com/semver/-/semver-5.5.1.tgz";
+        sha1 = "7dfdd8814bdb7cabc7be0fb1d734cfb66c940477";
+      };
+    }
+
+    {
+      name = "set-blocking-2.0.0.tgz";
+      path = fetchurl {
+        name = "set-blocking-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/set-blocking/-/set-blocking-2.0.0.tgz";
+        sha1 = "045f9782d011ae9a6803ddd382b24392b3d890f7";
+      };
+    }
+
+    {
+      name = "set-value-0.4.3.tgz";
+      path = fetchurl {
+        name = "set-value-0.4.3.tgz";
+        url  = "https://registry.yarnpkg.com/set-value/-/set-value-0.4.3.tgz";
+        sha1 = "7db08f9d3d22dc7f78e53af3c3bf4666ecdfccf1";
+      };
+    }
+
+    {
+      name = "set-value-2.0.0.tgz";
+      path = fetchurl {
+        name = "set-value-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/set-value/-/set-value-2.0.0.tgz";
+        sha1 = "71ae4a88f0feefbbf52d1ea604f3fb315ebb6274";
+      };
+    }
+
+    {
+      name = "shebang-command-1.2.0.tgz";
+      path = fetchurl {
+        name = "shebang-command-1.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/shebang-command/-/shebang-command-1.2.0.tgz";
+        sha1 = "44aac65b695b03398968c39f363fee5deafdf1ea";
+      };
+    }
+
+    {
+      name = "shebang-regex-1.0.0.tgz";
+      path = fetchurl {
+        name = "shebang-regex-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/shebang-regex/-/shebang-regex-1.0.0.tgz";
+        sha1 = "da42f49740c0b42db2ca9728571cb190c98efea3";
+      };
+    }
+
+    {
+      name = "signal-exit-3.0.2.tgz";
+      path = fetchurl {
+        name = "signal-exit-3.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/signal-exit/-/signal-exit-3.0.2.tgz";
+        sha1 = "b5fdc08f1287ea1178628e415e25132b73646c6d";
+      };
+    }
+
+    {
+      name = "snapdragon-node-2.1.1.tgz";
+      path = fetchurl {
+        name = "snapdragon-node-2.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/snapdragon-node/-/snapdragon-node-2.1.1.tgz";
+        sha1 = "6c175f86ff14bdb0724563e8f3c1b021a286853b";
+      };
+    }
+
+    {
+      name = "snapdragon-util-3.0.1.tgz";
+      path = fetchurl {
+        name = "snapdragon-util-3.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/snapdragon-util/-/snapdragon-util-3.0.1.tgz";
+        sha1 = "f956479486f2acd79700693f6f7b805e45ab56e2";
+      };
+    }
+
+    {
+      name = "snapdragon-0.8.2.tgz";
+      path = fetchurl {
+        name = "snapdragon-0.8.2.tgz";
+        url  = "https://registry.yarnpkg.com/snapdragon/-/snapdragon-0.8.2.tgz";
+        sha1 = "64922e7c565b0e14204ba1aa7d6964278d25182d";
+      };
+    }
+
+    {
+      name = "sntp-1.0.9.tgz";
+      path = fetchurl {
+        name = "sntp-1.0.9.tgz";
+        url  = "https://registry.yarnpkg.com/sntp/-/sntp-1.0.9.tgz";
+        sha1 = "6541184cc90aeea6c6e7b35e2659082443c66198";
+      };
+    }
+
+    {
+      name = "sntp-2.1.0.tgz";
+      path = fetchurl {
+        name = "sntp-2.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/sntp/-/sntp-2.1.0.tgz";
+        sha1 = "2c6cec14fedc2222739caf9b5c3d85d1cc5a2cc8";
+      };
+    }
+
+    {
+      name = "source-map-resolve-0.5.2.tgz";
+      path = fetchurl {
+        name = "source-map-resolve-0.5.2.tgz";
+        url  = "https://registry.yarnpkg.com/source-map-resolve/-/source-map-resolve-0.5.2.tgz";
+        sha1 = "72e2cc34095543e43b2c62b2c4c10d4a9054f259";
+      };
+    }
+
+    {
+      name = "source-map-url-0.4.0.tgz";
+      path = fetchurl {
+        name = "source-map-url-0.4.0.tgz";
+        url  = "https://registry.yarnpkg.com/source-map-url/-/source-map-url-0.4.0.tgz";
+        sha1 = "3e935d7ddd73631b97659956d55128e87b5084a3";
+      };
+    }
+
+    {
+      name = "source-map-0.4.4.tgz";
+      path = fetchurl {
+        name = "source-map-0.4.4.tgz";
+        url  = "https://registry.yarnpkg.com/source-map/-/source-map-0.4.4.tgz";
+        sha1 = "eba4f5da9c0dc999de68032d8b4f76173652036b";
+      };
+    }
+
+    {
+      name = "source-map-0.5.7.tgz";
+      path = fetchurl {
+        name = "source-map-0.5.7.tgz";
+        url  = "https://registry.yarnpkg.com/source-map/-/source-map-0.5.7.tgz";
+        sha1 = "8a039d2d1021d22d1ea14c80d8ea468ba2ef3fcc";
+      };
+    }
+
+    {
+      name = "source-map-0.6.1.tgz";
+      path = fetchurl {
+        name = "source-map-0.6.1.tgz";
+        url  = "https://registry.yarnpkg.com/source-map/-/source-map-0.6.1.tgz";
+        sha1 = "74722af32e9614e9c287a8d0bbde48b5e2f1a263";
+      };
+    }
+
+    {
+      name = "split-string-3.1.0.tgz";
+      path = fetchurl {
+        name = "split-string-3.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/split-string/-/split-string-3.1.0.tgz";
+        sha1 = "7cb09dda3a86585705c64b39a6466038682e8fe2";
+      };
+    }
+
+    {
+      name = "split-1.0.1.tgz";
+      path = fetchurl {
+        name = "split-1.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/split/-/split-1.0.1.tgz";
+        sha1 = "605bd9be303aa59fb35f9229fbea0ddec9ea07d9";
+      };
+    }
+
+    {
+      name = "sshpk-1.14.1.tgz";
+      path = fetchurl {
+        name = "sshpk-1.14.1.tgz";
+        url  = "https://registry.yarnpkg.com/sshpk/-/sshpk-1.14.1.tgz";
+        sha1 = "130f5975eddad963f1d56f92b9ac6c51fa9f83eb";
+      };
+    }
+
+    {
+      name = "static-extend-0.1.2.tgz";
+      path = fetchurl {
+        name = "static-extend-0.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/static-extend/-/static-extend-0.1.2.tgz";
+        sha1 = "60809c39cbff55337226fd5e0b520f341f1fb5c6";
+      };
+    }
+
+    {
+      name = "stealthy-require-1.1.1.tgz";
+      path = fetchurl {
+        name = "stealthy-require-1.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/stealthy-require/-/stealthy-require-1.1.1.tgz";
+        sha1 = "35b09875b4ff49f26a777e509b3090a3226bf24b";
+      };
+    }
+
+    {
+      name = "string-width-1.0.2.tgz";
+      path = fetchurl {
+        name = "string-width-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/string-width/-/string-width-1.0.2.tgz";
+        sha1 = "118bdf5b8cdc51a2a7e70d211e07e2b0b9b107d3";
+      };
+    }
+
+    {
+      name = "string-width-2.1.1.tgz";
+      path = fetchurl {
+        name = "string-width-2.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/string-width/-/string-width-2.1.1.tgz";
+        sha1 = "ab93f27a8dc13d28cac815c462143a6d9012ae9e";
+      };
+    }
+
+    {
+      name = "string_decoder-0.10.31.tgz";
+      path = fetchurl {
+        name = "string_decoder-0.10.31.tgz";
+        url  = "https://registry.yarnpkg.com/string_decoder/-/string_decoder-0.10.31.tgz";
+        sha1 = "62e203bc41766c6c28c9fc84301dab1c5310fa94";
+      };
+    }
+
+    {
+      name = "string_decoder-1.1.1.tgz";
+      path = fetchurl {
+        name = "string_decoder-1.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/string_decoder/-/string_decoder-1.1.1.tgz";
+        sha1 = "9cf1611ba62685d7030ae9e4ba34149c3af03fc8";
+      };
+    }
+
+    {
+      name = "stringstream-0.0.5.tgz";
+      path = fetchurl {
+        name = "stringstream-0.0.5.tgz";
+        url  = "https://registry.yarnpkg.com/stringstream/-/stringstream-0.0.5.tgz";
+        sha1 = "4e484cd4de5a0bbbee18e46307710a8a81621878";
+      };
+    }
+
+    {
+      name = "strip-ansi-3.0.1.tgz";
+      path = fetchurl {
+        name = "strip-ansi-3.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/strip-ansi/-/strip-ansi-3.0.1.tgz";
+        sha1 = "6a385fb8853d952d5ff05d0e8aaf94278dc63dcf";
+      };
+    }
+
+    {
+      name = "strip-ansi-4.0.0.tgz";
+      path = fetchurl {
+        name = "strip-ansi-4.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/strip-ansi/-/strip-ansi-4.0.0.tgz";
+        sha1 = "a8479022eb1ac368a871389b635262c505ee368f";
+      };
+    }
+
+    {
+      name = "strip-eof-1.0.0.tgz";
+      path = fetchurl {
+        name = "strip-eof-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/strip-eof/-/strip-eof-1.0.0.tgz";
+        sha1 = "bb43ff5598a6eb05d89b59fcd129c983313606bf";
+      };
+    }
+
+    {
+      name = "strip-json-comments-2.0.1.tgz";
+      path = fetchurl {
+        name = "strip-json-comments-2.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/strip-json-comments/-/strip-json-comments-2.0.1.tgz";
+        sha1 = "3c531942e908c2697c0ec344858c286c7ca0a60a";
+      };
+    }
+
+    {
+      name = "supports-color-4.2.0.tgz";
+      path = fetchurl {
+        name = "supports-color-4.2.0.tgz";
+        url  = "https://registry.yarnpkg.com/supports-color/-/supports-color-4.2.0.tgz";
+        sha1 = "ad986dc7eb2315d009b4d77c8169c2231a684037";
+      };
+    }
+
+    {
+      name = "supports-color-2.0.0.tgz";
+      path = fetchurl {
+        name = "supports-color-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/supports-color/-/supports-color-2.0.0.tgz";
+        sha1 = "535d045ce6b6363fa40117084629995e9df324c7";
+      };
+    }
+
+    {
+      name = "supports-color-3.2.3.tgz";
+      path = fetchurl {
+        name = "supports-color-3.2.3.tgz";
+        url  = "https://registry.yarnpkg.com/supports-color/-/supports-color-3.2.3.tgz";
+        sha1 = "65ac0504b3954171d8a64946b2ae3cbb8a5f54f6";
+      };
+    }
+
+    {
+      name = "supports-color-4.5.0.tgz";
+      path = fetchurl {
+        name = "supports-color-4.5.0.tgz";
+        url  = "https://registry.yarnpkg.com/supports-color/-/supports-color-4.5.0.tgz";
+        sha1 = "be7a0de484dec5c5cddf8b3d59125044912f635b";
+      };
+    }
+
+    {
+      name = "tar-pack-3.4.1.tgz";
+      path = fetchurl {
+        name = "tar-pack-3.4.1.tgz";
+        url  = "https://registry.yarnpkg.com/tar-pack/-/tar-pack-3.4.1.tgz";
+        sha1 = "e1dbc03a9b9d3ba07e896ad027317eb679a10a1f";
+      };
+    }
+
+    {
+      name = "tar-2.2.1.tgz";
+      path = fetchurl {
+        name = "tar-2.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/tar/-/tar-2.2.1.tgz";
+        sha1 = "8e4d2a256c0e2185c6b18ad694aec968b83cb1d1";
+      };
+    }
+
+    {
+      name = "tar-4.4.6.tgz";
+      path = fetchurl {
+        name = "tar-4.4.6.tgz";
+        url  = "https://registry.yarnpkg.com/tar/-/tar-4.4.6.tgz";
+        sha1 = "63110f09c00b4e60ac8bcfe1bf3c8660235fbc9b";
+      };
+    }
+
+    {
+      name = "temp-0.8.3.tgz";
+      path = fetchurl {
+        name = "temp-0.8.3.tgz";
+        url  = "https://registry.yarnpkg.com/temp/-/temp-0.8.3.tgz";
+        sha1 = "e0c6bc4d26b903124410e4fed81103014dfc1f59";
+      };
+    }
+
+    {
+      name = "through-2.3.8.tgz";
+      path = fetchurl {
+        name = "through-2.3.8.tgz";
+        url  = "http://registry.npmjs.org/through/-/through-2.3.8.tgz";
+        sha1 = "0dd4c9ffaabc357960b1b724115d7e0e86a2e1f5";
+      };
+    }
+
+    {
+      name = "to-object-path-0.3.0.tgz";
+      path = fetchurl {
+        name = "to-object-path-0.3.0.tgz";
+        url  = "https://registry.yarnpkg.com/to-object-path/-/to-object-path-0.3.0.tgz";
+        sha1 = "297588b7b0e7e0ac08e04e672f85c1f4999e17af";
+      };
+    }
+
+    {
+      name = "to-regex-range-2.1.1.tgz";
+      path = fetchurl {
+        name = "to-regex-range-2.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/to-regex-range/-/to-regex-range-2.1.1.tgz";
+        sha1 = "7c80c17b9dfebe599e27367e0d4dd5590141db38";
+      };
+    }
+
+    {
+      name = "to-regex-3.0.2.tgz";
+      path = fetchurl {
+        name = "to-regex-3.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/to-regex/-/to-regex-3.0.2.tgz";
+        sha1 = "13cfdd9b336552f30b51f33a8ae1b42a7a7599ce";
+      };
+    }
+
+    {
+      name = "tough-cookie-2.3.4.tgz";
+      path = fetchurl {
+        name = "tough-cookie-2.3.4.tgz";
+        url  = "https://registry.yarnpkg.com/tough-cookie/-/tough-cookie-2.3.4.tgz";
+        sha1 = "ec60cee38ac675063ffc97a5c18970578ee83655";
+      };
+    }
+
+    {
+      name = "tough-cookie-2.4.3.tgz";
+      path = fetchurl {
+        name = "tough-cookie-2.4.3.tgz";
+        url  = "https://registry.yarnpkg.com/tough-cookie/-/tough-cookie-2.4.3.tgz";
+        sha1 = "53f36da3f47783b0925afa06ff9f3b165280f781";
+      };
+    }
+
+    {
+      name = "traverse-0.3.9.tgz";
+      path = fetchurl {
+        name = "traverse-0.3.9.tgz";
+        url  = "https://registry.yarnpkg.com/traverse/-/traverse-0.3.9.tgz";
+        sha1 = "717b8f220cc0bb7b44e40514c22b2e8bbc70d8b9";
+      };
+    }
+
+    {
+      name = "tunnel-agent-0.6.0.tgz";
+      path = fetchurl {
+        name = "tunnel-agent-0.6.0.tgz";
+        url  = "https://registry.yarnpkg.com/tunnel-agent/-/tunnel-agent-0.6.0.tgz";
+        sha1 = "27a5dea06b36b04a0a9966774b290868f0fc40fd";
+      };
+    }
+
+    {
+      name = "tunnel-agent-0.4.3.tgz";
+      path = fetchurl {
+        name = "tunnel-agent-0.4.3.tgz";
+        url  = "https://registry.yarnpkg.com/tunnel-agent/-/tunnel-agent-0.4.3.tgz";
+        sha1 = "6373db76909fe570e08d73583365ed828a74eeeb";
+      };
+    }
+
+    {
+      name = "tweetnacl-0.14.5.tgz";
+      path = fetchurl {
+        name = "tweetnacl-0.14.5.tgz";
+        url  = "https://registry.yarnpkg.com/tweetnacl/-/tweetnacl-0.14.5.tgz";
+        sha1 = "5ae68177f192d4456269d108afa93ff8743f4f64";
+      };
+    }
+
+    {
+      name = "uglify-js-3.3.22.tgz";
+      path = fetchurl {
+        name = "uglify-js-3.3.22.tgz";
+        url  = "https://registry.yarnpkg.com/uglify-js/-/uglify-js-3.3.22.tgz";
+        sha1 = "e5f0e50ddd386b7e35b728b51600bf7a7ad0b0dc";
+      };
+    }
+
+    {
+      name = "uid-number-0.0.6.tgz";
+      path = fetchurl {
+        name = "uid-number-0.0.6.tgz";
+        url  = "https://registry.yarnpkg.com/uid-number/-/uid-number-0.0.6.tgz";
+        sha1 = "0ea10e8035e8eb5b8e4449f06da1c730663baa81";
+      };
+    }
+
+    {
+      name = "union-value-1.0.0.tgz";
+      path = fetchurl {
+        name = "union-value-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/union-value/-/union-value-1.0.0.tgz";
+        sha1 = "5c71c34cb5bad5dcebe3ea0cd08207ba5aa1aea4";
+      };
+    }
+
+    {
+      name = "unset-value-1.0.0.tgz";
+      path = fetchurl {
+        name = "unset-value-1.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/unset-value/-/unset-value-1.0.0.tgz";
+        sha1 = "8376873f7d2335179ffb1e6fc3a8ed0dfc8ab559";
+      };
+    }
+
+    {
+      name = "unzip-stream-0.3.0.tgz";
+      path = fetchurl {
+        name = "unzip-stream-0.3.0.tgz";
+        url  = "https://registry.yarnpkg.com/unzip-stream/-/unzip-stream-0.3.0.tgz";
+        sha1 = "c30c054cd6b0d64b13a23cd3ece911eb0b2b52d8";
+      };
+    }
+
+    {
+      name = "upath-1.1.0.tgz";
+      path = fetchurl {
+        name = "upath-1.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/upath/-/upath-1.1.0.tgz";
+        sha1 = "35256597e46a581db4793d0ce47fa9aebfc9fabd";
+      };
+    }
+
+    {
+      name = "urix-0.1.0.tgz";
+      path = fetchurl {
+        name = "urix-0.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/urix/-/urix-0.1.0.tgz";
+        sha1 = "da937f7a62e21fec1fd18d49b35c2935067a6c72";
+      };
+    }
+
+    {
+      name = "use-3.1.1.tgz";
+      path = fetchurl {
+        name = "use-3.1.1.tgz";
+        url  = "https://registry.yarnpkg.com/use/-/use-3.1.1.tgz";
+        sha1 = "d50c8cac79a19fbc20f2911f56eb973f4e10070f";
+      };
+    }
+
+    {
+      name = "util-deprecate-1.0.2.tgz";
+      path = fetchurl {
+        name = "util-deprecate-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/util-deprecate/-/util-deprecate-1.0.2.tgz";
+        sha1 = "450d4dc9fa70de732762fbd2d4a28981419a0ccf";
+      };
+    }
+
+    {
+      name = "uuid-3.3.2.tgz";
+      path = fetchurl {
+        name = "uuid-3.3.2.tgz";
+        url  = "https://registry.yarnpkg.com/uuid/-/uuid-3.3.2.tgz";
+        sha1 = "1b4af4955eb3077c501c23872fc6513811587131";
+      };
+    }
+
+    {
+      name = "uuid-3.2.1.tgz";
+      path = fetchurl {
+        name = "uuid-3.2.1.tgz";
+        url  = "https://registry.yarnpkg.com/uuid/-/uuid-3.2.1.tgz";
+        sha1 = "12c528bb9d58d0b9265d9a2f6f0fe8be17ff1f14";
+      };
+    }
+
+    {
+      name = "verror-1.10.0.tgz";
+      path = fetchurl {
+        name = "verror-1.10.0.tgz";
+        url  = "https://registry.yarnpkg.com/verror/-/verror-1.10.0.tgz";
+        sha1 = "3a105ca17053af55d6e270c1f8288682e18da400";
+      };
+    }
+
+    {
+      name = "which-module-2.0.0.tgz";
+      path = fetchurl {
+        name = "which-module-2.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/which-module/-/which-module-2.0.0.tgz";
+        sha1 = "d9ef07dce77b9902b8a3a8fa4b31c3e3f7e6e87a";
+      };
+    }
+
+    {
+      name = "which-1.3.1.tgz";
+      path = fetchurl {
+        name = "which-1.3.1.tgz";
+        url  = "https://registry.yarnpkg.com/which/-/which-1.3.1.tgz";
+        sha1 = "a45043d54f5805316da8d62f9f50918d3da70b0a";
+      };
+    }
+
+    {
+      name = "wide-align-1.1.3.tgz";
+      path = fetchurl {
+        name = "wide-align-1.1.3.tgz";
+        url  = "https://registry.yarnpkg.com/wide-align/-/wide-align-1.1.3.tgz";
+        sha1 = "ae074e6bdc0c14a431e804e624549c633b000457";
+      };
+    }
+
+    {
+      name = "wrap-ansi-2.1.0.tgz";
+      path = fetchurl {
+        name = "wrap-ansi-2.1.0.tgz";
+        url  = "http://registry.npmjs.org/wrap-ansi/-/wrap-ansi-2.1.0.tgz";
+        sha1 = "d8fc3d284dd05794fe84973caecdd1cf824fdd85";
+      };
+    }
+
+    {
+      name = "wrappy-1.0.2.tgz";
+      path = fetchurl {
+        name = "wrappy-1.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/wrappy/-/wrappy-1.0.2.tgz";
+        sha1 = "b5243d8f3ec1aa35f1364605bc0d1036e30ab69f";
+      };
+    }
+
+    {
+      name = "xmlbuilder-8.2.2.tgz";
+      path = fetchurl {
+        name = "xmlbuilder-8.2.2.tgz";
+        url  = "https://registry.yarnpkg.com/xmlbuilder/-/xmlbuilder-8.2.2.tgz";
+        sha1 = "69248673410b4ba42e1a6136551d2922335aa773";
+      };
+    }
+
+    {
+      name = "xregexp-4.0.0.tgz";
+      path = fetchurl {
+        name = "xregexp-4.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/xregexp/-/xregexp-4.0.0.tgz";
+        sha1 = "e698189de49dd2a18cc5687b05e17c8e43943020";
+      };
+    }
+
+    {
+      name = "xtend-4.0.1.tgz";
+      path = fetchurl {
+        name = "xtend-4.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/xtend/-/xtend-4.0.1.tgz";
+        sha1 = "a5c6d532be656e23db820efb943a1f04998d63af";
+      };
+    }
+
+    {
+      name = "y18n-4.0.0.tgz";
+      path = fetchurl {
+        name = "y18n-4.0.0.tgz";
+        url  = "https://registry.yarnpkg.com/y18n/-/y18n-4.0.0.tgz";
+        sha1 = "95ef94f85ecc81d007c264e190a120f0a3c8566b";
+      };
+    }
+
+    {
+      name = "yallist-2.1.2.tgz";
+      path = fetchurl {
+        name = "yallist-2.1.2.tgz";
+        url  = "https://registry.yarnpkg.com/yallist/-/yallist-2.1.2.tgz";
+        sha1 = "1c11f9218f076089a47dd512f93c6699a6a81d52";
+      };
+    }
+
+    {
+      name = "yallist-3.0.2.tgz";
+      path = fetchurl {
+        name = "yallist-3.0.2.tgz";
+        url  = "https://registry.yarnpkg.com/yallist/-/yallist-3.0.2.tgz";
+        sha1 = "8452b4bb7e83c7c188d8041c1a837c773d6d8bb9";
+      };
+    }
+
+    {
+      name = "yargs-parser-10.1.0.tgz";
+      path = fetchurl {
+        name = "yargs-parser-10.1.0.tgz";
+        url  = "https://registry.yarnpkg.com/yargs-parser/-/yargs-parser-10.1.0.tgz";
+        sha1 = "7202265b89f7e9e9f2e5765e0fe735a905edbaa8";
+      };
+    }
+
+    {
+      name = "yargs-12.0.1.tgz";
+      path = fetchurl {
+        name = "yargs-12.0.1.tgz";
+        url  = "https://registry.yarnpkg.com/yargs/-/yargs-12.0.1.tgz";
+        sha1 = "6432e56123bb4e7c3562115401e98374060261c2";
+      };
+    }
+  ];
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
new file mode 100644
index 000000000000..c8524330ea56
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/default.nix
@@ -0,0 +1,11 @@
+{ callPackage }:
+rec {
+
+  git = callPackage ./git-resource {};
+
+  docker-image = callPackage ./docker-image-resource {};
+
+  registry-image = callPackage ./registry-image-resource {};
+
+  time = callPackage ./time-resource {};
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix
new file mode 100644
index 000000000000..bfa9d24ced41
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/default.nix
@@ -0,0 +1,108 @@
+{
+  buildEnv,
+  buildGoPackage,
+  callPackage,
+  dockerTools,
+  fetchFromGitHub,
+  pkgs,
+  runCommand,
+  stdenv,
+}:
+let
+  version = "1.0.0";
+
+  src =
+  let
+    src = fetchFromGitHub {
+      owner = "concourse";
+      repo = "docker-image-resource";
+      rev = "v${version}";
+      sha256 = "1yfxwc9n1b2j0324n1fn9lyvly93jc6s1v3mlljbrkjpm9kl8izg";
+    };
+  in
+    stdenv.mkDerivation {
+      name = "patched-docker-image-resource";
+      inherit src;
+      patches = [ ./timeout.patch ];
+      installPhase = ''
+        mkdir -p $out
+        cp -a ./. $out/
+      '';
+    };
+
+  docker-image-resource = buildGoPackage {
+    name = "docker-image-resource";
+    inherit src;
+    goPackagePath = "github.com/concourse/docker-image-resource";
+    subPackages = [
+      "cmd/check"
+      "cmd/print-metadata"
+      "vendor/github.com/awslabs/amazon-ecr-credential-helper/ecr-login/cmd"
+    ];
+    goDeps = ./deps.nix;
+  };
+
+  env = buildEnv {
+    name = "system-path";
+    ignoreCollisions = true;
+    paths = with pkgs; [
+      bashInteractive
+      cacert
+      coreutils
+      docker
+      gawk
+      gnugrep
+      gnused
+      gnutar
+      iproute
+      jq
+      utillinux
+      xz
+    ];
+    postBuild = ''
+      mkdir -p $out/opt/resource
+      pushd $out
+        ln -st opt/resource/ ${docker-image-resource}/bin/*
+        cp -R ${src}/assets/. opt/resource/
+        ln -s ${docker-image-resource}/bin/cmd opt/resource/ecr-login
+        ln -s ${docker-image-resource}/bin/cmd bin/docker-credential-ecr-login
+      popd
+    '';
+  };
+
+  image =
+    dockerTools.buildImage {
+      name = "docker-image-resource";
+      tag = "latest";
+      contents = env;
+      config.Env = [
+        "PATH=/bin"
+        "GIT_SSL_CAINFO=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
+        "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
+      ];
+    };
+
+  dir =
+    runCommand
+    "docker-image-resource-dir"
+    {
+      metadata = builtins.toJSON {
+        type = "docker-image";
+        inherit version;
+        privileged = true;
+      };
+      src = image;
+      passAsFile = [ "metadata" ];
+    }
+    ''
+      mkdir -p $out
+      tar -xzf $src
+      for layer in `find . -name 'layer.tar'`; do
+          gzip -c $layer > $out/rootfs.tgz
+      done
+      cp $metadataPath $out/resource_metadata.json
+    '';
+in
+{
+  inherit dir version src;
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/deps.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/deps.nix
new file mode 100644
index 000000000000..86461f97f1f5
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/deps.nix
@@ -0,0 +1,222 @@
+[
+
+  {
+    goPackagePath = "github.com/Sirupsen/logrus";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Sirupsen/logrus";
+      rev = "a283a10442df";
+      sha256 = "0fjik70zr6s2svywsngray6calmflll6bqpjqisql8w5p91l4nb9";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/aws/aws-sdk-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/aws/aws-sdk-go";
+      rev = "8e3cbe8bc611";
+      sha256 = "1sqh7nfy5m7sjf9ia985y8my1jamq87akq3y30rsi7q5m0msy6xw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/awslabs/amazon-ecr-credential-helper";
+    fetch = {
+      type = "git";
+      url = "https://github.com/awslabs/amazon-ecr-credential-helper";
+      rev = "b689e22ad1e9";
+      sha256 = "1z6lakkqi933d5vxb54jrwjjp3chy44wvdbfa3x7pmq633mqml32";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/cihub/seelog";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cihub/seelog";
+      rev = "a98235bd6d92";
+      sha256 = "0dmzf5w55hbvm43p1mz6dxxrqsi9j3rj09s4ra55v3dx7hwn50s6";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/concourse/retryhttp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/concourse/retryhttp";
+      rev = "dd24ee5a434d";
+      sha256 = "1j2hk9r4lpxx2px066198m0y4v7f6ds65bdgywq2jr5dcjqkjpac";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/docker/distribution";
+    fetch = {
+      type = "git";
+      url = "https://github.com/docker/distribution";
+      rev = "4abae2ae560b";
+      sha256 = "166fwdq51qaf7khw0rlgjfbah9jpp5gpf9bvz3s4vggl9qi1d6yj";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/docker/docker-credential-helpers";
+    fetch = {
+      type = "git";
+      url = "https://github.com/docker/docker-credential-helpers";
+      rev = "v0.4.1";
+      sha256 = "1rdlqni2l4zrjk74ha95hx6ysva5v2qijjx0n3hp4pk7zzn3nwlb";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/docker/libtrust";
+    fetch = {
+      type = "git";
+      url = "https://github.com/docker/libtrust";
+      rev = "aabc10ec26b7";
+      sha256 = "1lwslbggzc2b0c4wxl5pn6i2nfgz5jz8f7s7vnid9mrlsk59h7s1";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-ini/ini";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-ini/ini";
+      rev = "060d7da055ba";
+      sha256 = "0z8z08gsx1jy3piiihq9bcc2c14jlbqkkbpvm06glkx7dzb47dqb";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gorilla/context";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gorilla/context";
+      rev = "aed02d124ae4";
+      sha256 = "0x95q86wqbfkjvna1rx5wl4kmqf7l1wm4vkr084lsn6imm3gkkpl";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gorilla/mux";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gorilla/mux";
+      rev = "d391bea3118c";
+      sha256 = "0vd3pmhsr862bxss246hw73rxc16spz0kabdgsn7pmya27ybr8d4";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/errwrap";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/errwrap";
+      rev = "7554cd9344ce";
+      sha256 = "0kmv0p605di6jc8i1778qzass18m0mv9ks9vxxrfsiwcp4la82jf";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-multierror";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-multierror";
+      rev = "d30f09973e19";
+      sha256 = "0dc02mvv11hvanh12nhw8jsislnxf6i4gkh6vcil0x23kj00z3iz";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/jmespath/go-jmespath";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jmespath/go-jmespath";
+      rev = "53d419364047";
+      sha256 = "0598adgf22j8hkl90rl1lrynr11y1cispr5pyrg2lr4qg1n0zk81";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mitchellh/go-homedir";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/go-homedir";
+      rev = "981ab348d865";
+      sha256 = "1qbsyr3k19pmmawfza32p4v42q8hpkqxf7rpba2irhcd7x9296va";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/ginkgo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/ginkgo";
+      rev = "09289bfe14b6";
+      sha256 = "1d68w6xkfnyfajv6y7hr85iwg95jyhdms2k039vdj7xpffp7rszi";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/gomega";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/gomega";
+      rev = "9ed8da19f215";
+      sha256 = "0a5z9wcb63m3gvyc1sn85zawgpdk2cbhbf3dg97riifz1jn13kki";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/pivotal-golang/clock";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pivotal-golang/clock";
+      rev = "da8295109ceb";
+      sha256 = "0cq8jpwpdwgrv6afr0w6w4r0zc3prbryadys8k8a4rzy0b0fcf3w";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/pivotal-golang/lager";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pivotal-golang/lager";
+      rev = "7639e31ce662";
+      sha256 = "1q01b88567s3as14p8plkix2g7l7n462gqfbc9fadprddnzjlr5v";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/net";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/net";
+      rev = "f841c39de738";
+      sha256 = "169jzl5x0k2sl5mv70wwrkz8lig2wab85n3ay2jmb5jpy8rq12a3";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/sys";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sys";
+      rev = "d4feaf1a7e61";
+      sha256 = "0i5r4gbkw83wmlnr3vsjyb2vp3aghz86z232p8n9q7cwxhilm5k8";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/yaml.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/yaml.v2";
+      rev = "e4d366fc3c79";
+      sha256 = "1himz6569rcgn27q6sdrwvdldx45q2spgjb5cfihgb80zww8di8x";
+    };
+  }
+]
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/timeout.patch b/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/timeout.patch
new file mode 100644
index 000000000000..e13d6a88e68f
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/docker-image-resource/timeout.patch
@@ -0,0 +1,13 @@
+diff --git a/assets/common.sh b/assets/common.sh
+index 5e6b185..22dbf72 100644
+--- a/assets/common.sh
++++ b/assets/common.sh
+@@ -93,7 +93,7 @@ start_docker() {
+   declare -fx try_start
+   trap stop_docker EXIT
+ 
+-  if ! timeout -t ${STARTUP_TIMEOUT} bash -ce 'while true; do try_start && break; done'; then
++  if ! timeout ${STARTUP_TIMEOUT} bash -ce 'while true; do try_start && break; done'; then
+     echo Docker failed to start within ${STARTUP_TIMEOUT} seconds.
+     return 1
+   fi
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix
new file mode 100644
index 000000000000..0e065c195876
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/git-resource/default.nix
@@ -0,0 +1,88 @@
+{
+  buildEnv,
+  buildGoPackage,
+  callPackage,
+  dockerTools,
+  fetchFromGitHub,
+  pkgs,
+  runCommand,
+}:
+let
+  version = "1.0.1";
+  src = fetchFromGitHub {
+    owner = "concourse";
+    repo = "git-resource";
+    rev = "v${version}";
+    sha256 = "1nhzk9mxawzvdwk601ykllwhalfc64hpfva1x2v3xsacsgn3zvym";
+  };
+  env = buildEnv {
+    name = "system-path";
+    ignoreCollisions = true;
+    paths = with pkgs; [
+      bashInteractive
+      cacert
+      coreutils
+      docker
+      gawk
+      git
+      git-crypt
+      git-lfs
+      gnupg
+      gnused
+      gnutar
+      gzip
+      jq
+      openssh
+      proxytunnel
+      xz
+    ];
+    postBuild = ''
+      mkdir -p $out/root $out/opt/resource
+      cp -a ${src}/assets/. $out/opt/resource/
+
+      cat >$out/etc/gitconfig <<EOF
+      [user]
+        email = git@localhost
+        name = git
+      [http]
+        sslcainfo = ${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt
+      EOF
+    '';
+  };
+
+  image =
+    dockerTools.buildImage {
+      name = "git-resource";
+      tag = "latest";
+      contents = env;
+      config.Env = [
+        "PATH=/bin"
+        "GIT_SSL_CAINFO=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
+        "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
+      ];
+    };
+
+  dir =
+    runCommand
+    "git-resource-dir"
+    {
+      metadata = builtins.toJSON {
+        type = "git";
+        inherit version;
+        privileged = false;
+      };
+      src = image;
+      passAsFile = [ "metadata" ];
+    }
+    ''
+      mkdir -p $out
+      tar -xzf $src
+      for layer in `find . -name 'layer.tar'`; do
+          gzip -c $layer > $out/rootfs.tgz
+      done
+      cp $metadataPath $out/resource_metadata.json
+    '';
+in
+{
+  inherit dir version src;
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/make-resource-dir.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/make-resource-dir.nix
new file mode 100644
index 000000000000..6f308a4378c9
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/make-resource-dir.nix
@@ -0,0 +1,16 @@
+{ runCommand, linkFarm }:
+let
+  inherit (builtins) map attrNames;
+  mkResourcesDir =
+  resources:
+  linkFarm
+    "concourse-resources"
+    (map
+      (res: {
+        name = res;
+        path = resources."${res}".dir;
+      })
+      (attrNames resources)
+    );
+in
+mkResourcesDir
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
new file mode 100644
index 000000000000..4ae081563609
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/default.nix
@@ -0,0 +1,69 @@
+{
+  buildEnv,
+  buildGoPackage,
+  callPackage,
+  dockerTools,
+  fetchFromGitHub,
+  pkgs,
+  runCommand,
+}:
+let
+  version = "0.1.1";
+  registry-image-resource = buildGoPackage {
+    name = "registry-image-resource";
+    goPackagePath = "github.com/concourse/registry-image-resource";
+    goDeps = ./deps.nix;
+    src = fetchFromGitHub {
+      owner = "concourse";
+      repo = "registry-image-resource";
+      rev = "v${version}";
+      sha256 = "134fqvvcyldhpkv38f0anlrmplmsz0if71fvmgzm1d0wi5lxg9za";
+    };
+  };
+
+  env = buildEnv {
+    name = "system-path";
+    ignoreCollisions = true;
+    paths = with pkgs; [ bashInteractive cacert unzip zip gnutar tzdata ];
+    postBuild = ''
+      mkdir -p $out/opt
+      ln -s ${registry-image-resource}/bin $out/opt/resource
+    '';
+  };
+
+  image =
+    dockerTools.buildImage {
+      name = "registry-image-resource";
+      tag = "latest";
+      contents = env;
+      config.Env = [
+        "PATH=/bin"
+        "GIT_SSL_CAINFO=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
+        "SSL_CERT_FILE=${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt"
+      ];
+    };
+
+  dir =
+    runCommand
+    "registry-image-resource-dir"
+    {
+      metadata = builtins.toJSON {
+        type = "registry-image";
+        inherit version;
+        privileged = false;
+      };
+      src = image;
+      passAsFile = [ "metadata" ];
+    }
+    ''
+      mkdir -p $out
+      tar -xzf $src
+      for layer in `find . -name 'layer.tar'`; do
+          gzip -c $layer > $out/rootfs.tgz
+      done
+      cp $metadataPath $out/resource_metadata.json
+    '';
+in
+{
+  inherit dir version;
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/deps.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/deps.nix
new file mode 100644
index 000000000000..6cca7443351a
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/registry-image-resource/deps.nix
@@ -0,0 +1,332 @@
+[
+
+  {
+    goPackagePath = "github.com/VividCortex/ewma";
+    fetch = {
+      type = "git";
+      url = "https://github.com/VividCortex/ewma";
+      rev = "v1.1.1";
+      sha256 = "14v2dy5gqchjn7k0sd6cx59ms42v681r6xz7cb1kspp4b28a74rw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/concourse/go-archive";
+    fetch = {
+      type = "git";
+      url = "https://github.com/concourse/go-archive";
+      rev = "784931698f4f";
+      sha256 = "19cy51yi4sdr3i6agxk0kn0i8lxdcv4hi8wi24wy5nqbpcr5g1mp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/davecgh/go-spew";
+    fetch = {
+      type = "git";
+      url = "https://github.com/davecgh/go-spew";
+      rev = "v1.1.0";
+      sha256 = "0d4jfmak5p6lb7n2r6yvf5p1zcw0l8j74kn55ghvr7zr7b7axm6c";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/fatih/color";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fatih/color";
+      rev = "v1.7.0";
+      sha256 = "0v8msvg38r8d1iiq2i5r4xyfx0invhc941kjrsg5gzwvagv55inv";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/fsnotify/fsnotify";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fsnotify/fsnotify";
+      rev = "v1.4.7";
+      sha256 = "07va9crci0ijlivbb7q57d2rz9h27zgn2fsm60spjsqpdbvyrx4g";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/golang/protobuf";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/protobuf";
+      rev = "v1.1.0";
+      sha256 = "0ya4ha7m20bw048m1159ppqzlvda4x0vdprlbk5sdgmy74h3xcdq";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/google/go-cmp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-cmp";
+      rev = "v0.2.0";
+      sha256 = "1fbv0x27k9sn8svafc0hjwsnckk864lv4yi7bvzrxvmd3d5hskds";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/google/go-containerregistry";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-containerregistry";
+      rev = "52f3c54ec23c";
+      sha256 = "1aqx3kcwgga2x7sbwyb4026f5phvnaavla688sjv6bswdxb1nnwr";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hpcloud/tail";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hpcloud/tail";
+      rev = "v1.0.0";
+      sha256 = "1njpzc0pi1acg5zx9y6vj9xi6ksbsc5d387rd6904hy6rh2m6kn0";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/kr/pretty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/pretty";
+      rev = "v0.1.0";
+      sha256 = "18m4pwg2abd0j9cn5v3k2ksk9ig4vlwxmlw9rrglanziv9l967qp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/kr/pty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/pty";
+      rev = "v1.1.1";
+      sha256 = "0383f0mb9kqjvncqrfpidsf8y6ns5zlrc91c6a74xpyxjwvzl2y6";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/kr/text";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/text";
+      rev = "v0.1.0";
+      sha256 = "1gm5bsl01apvc84bw06hasawyqm4q84vx1pm32wr9jnd7a8vjgj1";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mattn/go-colorable";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-colorable";
+      rev = "v0.0.9";
+      sha256 = "1nwjmsppsjicr7anq8na6md7b1z84l9ppnlr045hhxjvbkqwalvx";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mattn/go-isatty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-isatty";
+      rev = "v0.0.3";
+      sha256 = "06w45aqz2a6yrk25axbly2k5wmsccv8cspb94bfmz4izvw8h927n";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/ginkgo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/ginkgo";
+      rev = "v1.6.0";
+      sha256 = "0x0gc89vgq38xhgmi2h22bhr73cf2gmk42g89nz89k8dgg9hhr25";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/gomega";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/gomega";
+      rev = "v1.4.1";
+      sha256 = "14179j7pj1h2vx60i68x2m6650ldji4xhanhc702i8a8iy7b49ja";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/opencontainers/go-digest";
+    fetch = {
+      type = "git";
+      url = "https://github.com/opencontainers/go-digest";
+      rev = "v1.0.0-rc1";
+      sha256 = "01gc7fpn8ax429024p2fcx3yb18axwz5bjf2hqxlii1jbsgw4bh9";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/opencontainers/image-spec";
+    fetch = {
+      type = "git";
+      url = "https://github.com/opencontainers/image-spec";
+      rev = "v1.0.1";
+      sha256 = "03dvbj3dln8c55v9gp79mgmz2yi2ws3r08iyz2fk41y3i22iaw1q";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/pmezard/go-difflib";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pmezard/go-difflib";
+      rev = "v1.0.0";
+      sha256 = "0c1cn55m4rypmscgf0rrb88pn58j3ysvc2d0432dp3c6fqg6cnzw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/sirupsen/logrus";
+    fetch = {
+      type = "git";
+      url = "https://github.com/sirupsen/logrus";
+      rev = "v1.0.6";
+      sha256 = "029irw2lsbqi944gdrbkwdw0m2794sqni4g21gsnmz142hbzds8c";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/stretchr/testify";
+    fetch = {
+      type = "git";
+      url = "https://github.com/stretchr/testify";
+      rev = "v1.2.2";
+      sha256 = "0dlszlshlxbmmfxj5hlwgv3r22x0y1af45gn1vd198nvvs3pnvfs";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/vbauerster/mpb";
+    fetch = {
+      type = "git";
+      url = "https://github.com/vbauerster/mpb";
+      rev = "v3.3.1";
+      sha256 = "1826w0rm6bapsyzlqn2sxizlrdzpqp9xxiqlg5rs4ayg2w0r3zz7";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/crypto";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/crypto";
+      rev = "f027049dab0a";
+      sha256 = "026475grqvylk9n2ld4ygaxmzck6v97j48sc2x58jjsmqflnhzld";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/net";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/net";
+      rev = "f4c29de78a2a";
+      sha256 = "02nibjrr1il8sxnr0w1s5fj7gz6ayhg3hsywf948qhc68n5adv8x";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/sync";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sync";
+      rev = "1d60e4601c6f";
+      sha256 = "046jlanz2lkxq1r57x9bl6s4cvfqaic6p2xybsj8mq1120jv4rs6";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/sys";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sys";
+      rev = "2be389f392cd";
+      sha256 = "13kpzm947r2298n7p4wk5ql59ss6fqsn5padr0q0rms3yshdvz0h";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/text";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/text";
+      rev = "v0.3.0";
+      sha256 = "0r6x6zjzhr8ksqlpiwm5gdd7s209kwk5p4lw54xjvz10cs3qlq19";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/airbrake/gobrake.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/airbrake/gobrake.v2";
+      rev = "v2.0.9";
+      sha256 = "1x06f7n7qlyzqgyz0sdfcidf3w4ldn6zs6qx2mhibggk2z4whcjw";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/check.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/check.v1";
+      rev = "788fd7840127";
+      sha256 = "0v3bim0j375z81zrpr5qv42knqs0y2qv2vkjiqi5axvb78slki1a";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/fsnotify.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/fsnotify.v1";
+      rev = "v1.4.7";
+      sha256 = "07va9crci0ijlivbb7q57d2rz9h27zgn2fsm60spjsqpdbvyrx4g";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/gemnasium/logrus-airbrake-hook.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/gemnasium/logrus-airbrake-hook.v2";
+      rev = "v2.1.2";
+      sha256 = "0sbg0dn6cysmf8f2bi209jwl4jnpiwp4rdghnxlzirw3c32ms5y5";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/tomb.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/tomb.v1";
+      rev = "dd632973f1e7";
+      sha256 = "1lqmq1ag7s4b3gc3ddvr792c5xb5k6sfn0cchr3i2s7f1c231zjv";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/yaml.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/yaml.v2";
+      rev = "v2.2.1";
+      sha256 = "0dwjrs2lp2gdlscs7bsrmyc5yf6mm4fvgw71bzr9mv2qrd2q73s1";
+    };
+  }
+]
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/default.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/default.nix
new file mode 100644
index 000000000000..30a7c740a8c1
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/default.nix
@@ -0,0 +1,72 @@
+{
+  buildEnv,
+  buildGoPackage,
+  callPackage,
+  dockerTools,
+  fetchFromGitHub,
+  pkgs,
+  runCommand,
+}:
+let
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "concourse";
+    repo = "time-resource";
+    rev = "v${version}";
+    sha256 = "14jmk7rlzvf8s4lfy5znjfqbq6bxavhqwbdw5np0n71ky3k2kjs1";
+  };
+
+  time-resource = buildGoPackage {
+    name = "time-resource";
+    goPackagePath = "github.com/concourse/time-resource";
+    inherit src;
+    goDeps = ./deps.nix;
+  };
+
+  env = buildEnv {
+    name = "system-path";
+    ignoreCollisions = true;
+    paths = with pkgs; [
+      tzdata
+    ];
+    postBuild = ''
+      mkdir -p $out/opt
+      ln -s ${time-resource}/bin $out/opt/resource
+    '';
+  };
+
+  image =
+    dockerTools.buildImage {
+      name = "time-resource";
+      tag = "latest";
+      contents = env;
+      config.Env = [
+        "PATH=/bin"
+      ];
+    };
+
+  dir =
+    runCommand
+    "time-resource-dir"
+    {
+      metadata = builtins.toJSON {
+        type = "time";
+        inherit version;
+        privileged = false;
+      };
+      src = image;
+      passAsFile = [ "metadata" ];
+    }
+    ''
+      mkdir -p $out
+      tar -xzf $src
+      for layer in `find . -name 'layer.tar'`; do
+          gzip -c $layer > $out/rootfs.tgz
+      done
+      cp $metadataPath $out/resource_metadata.json
+    '';
+in
+{
+  inherit dir version src;
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/deps.nix b/pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/deps.nix
new file mode 100644
index 000000000000..ddaf1864d782
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/time-resource/deps.nix
@@ -0,0 +1,32 @@
+[
+
+  {
+    goPackagePath = "github.com/onsi/ginkgo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/ginkgo";
+      rev = "v1.3.0";
+      sha256 = "1b0m1bzx01ac52k4w6nssqipkzr23vc6sk4fp42gzn098n2y30rw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/gomega";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/gomega";
+      rev = "2152b45fa28a";
+      sha256 = "0amjlkawp84mmdqjgdamf93p1546cla6h4wwrx7hf5r862r2qcw2";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/sys";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sys";
+      rev = "8014b7b116a6";
+      sha256 = "1ld5nr0zqjgkny7d5biix9hbnxnlzxxa5nspnal2q2c7wnai8apa";
+    };
+  }
+]
diff --git a/pkgs/development/tools/continuous-integration/concourse/default.nix b/pkgs/development/tools/continuous-integration/concourse/default.nix
new file mode 100644
index 000000000000..04240820a035
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/default.nix
@@ -0,0 +1,63 @@
+{
+  buildGoPackage,
+  callPackage,
+  fetchFromGitHub,
+  go-packr,
+  stdenv,
+}:
+
+let
+
+  version = "d41bd4369bedff638cb02ad16ab042c3c9165b3a";
+
+  src = fetchFromGitHub {
+    repo = "concourse";
+    owner = "concourse";
+    rev = "${version}";
+    sha256 = "1wmx675xrav3mwcmk52fav69wmni8cn1xf9xklk18lpr8vz7khcw";
+  };
+
+  main-asset = callPackage ./assets/main {
+    inherit src;
+  };
+
+  resources = import ./assets/resources { inherit callPackage; };
+
+  # TODO: Set this
+  worker_vesion = "";
+
+  mkResourcesDir = callPackage ./assets/resources/make-resource-dir.nix {};
+
+  resourceDir = mkResourcesDir resources;
+in
+buildGoPackage rec {
+  passthru = {
+    inherit resources main-asset mkResourcesDir resourceDir;
+  };
+
+  name = "concourse-unstable";
+  goPackagePath = "github.com/concourse/concourse";
+  subPackages = [ "bin/cmd/concourse" "fly"];
+  goDeps = ./deps.nix;
+  nativeBuildInputs = [ go-packr ];
+  inherit src;
+
+  preBuild = ''
+    cp -R ${main-asset}/. go/src/github.com/concourse/concourse/web/
+    packr -i go/src/github.com/concourse
+  '';
+
+  # TODO: Get Worker version
+  #-X github.com/concourse/atc/atccmd.WorkerVersion=${worker_version}
+  #-X main.WorkerVersion=${worker_version}
+  buildFlagsArray = ''
+    -ldflags=
+    -X github.com/concourse/concourse/fly/version.Version=${version}
+    -X main.Version=${version}
+    -X github.com/concourse/concourse/atc/atccmd.Version=${version}
+  '';
+
+  meta = {
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/deps.nix b/pkgs/development/tools/continuous-integration/concourse/deps.nix
new file mode 100644
index 000000000000..e8b910d471a0
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/deps.nix
@@ -0,0 +1,2222 @@
+[
+
+  {
+    goPackagePath = "bou.ke/monkey";
+    fetch = {
+      type = "git";
+      url = "https://github.com/bouk/monkey";
+      rev = "v1.0.1";
+      sha256 = "050y07pwx5zk7fchp0lhf35w417sml7lxkkzly8f932fy25rydz5";
+    };
+  }
+
+  {
+    goPackagePath = "cloud.google.com/go";
+    fetch = {
+      type = "git";
+      url = "https://code.googlesource.com/gocloud";
+      rev = "v0.28.0";
+      sha256 = "1zf8imq0hgba13rbn260pqf2qd41cg3i4wzzq2i0li3lxnjglkv1";
+    };
+  }
+
+  {
+    goPackagePath = "code.cloudfoundry.org/clock";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cloudfoundry/clock";
+      rev = "02e53af36e6c";
+      sha256 = "0bpfxf21flb9lqwjr95skaw58zajb54s62g3h68lcxxcp4gfdba4";
+    };
+  }
+
+  {
+    goPackagePath = "code.cloudfoundry.org/credhub-cli";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cloudfoundry-incubator/credhub-cli";
+      rev = "814bc1b711fe";
+      sha256 = "03429hi89pclk832266jv9wcg9ya59mkj51npvi7vvz7f1sa12i8";
+    };
+  }
+
+  {
+    goPackagePath = "code.cloudfoundry.org/garden";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cloudfoundry/garden";
+      rev = "7999b305fe99";
+      sha256 = "17qjrckyq1nb8q9ns74inl3m08kwi9hviwk85mm9i4xhs03947qa";
+    };
+  }
+
+  {
+    goPackagePath = "code.cloudfoundry.org/lager";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cloudfoundry/lager";
+      rev = "v1.1.0";
+      sha256 = "1wa63l1iqfikfi0f4gfnw0i33xslyi0zsqhxdar0nhvgfsp61zfi";
+    };
+  }
+
+  {
+    goPackagePath = "code.cloudfoundry.org/localip";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cloudfoundry/localip";
+      rev = "b88ad0dea95c";
+      sha256 = "1w04dmacb08zd62zqq9fbj1cwmsdxnxnm17bn0k9rfyzw5343xn1";
+    };
+  }
+
+  {
+    goPackagePath = "code.cloudfoundry.org/urljoiner";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cloudfoundry/urljoiner";
+      rev = "5cabba6c0a50";
+      sha256 = "0mm6sqbm5j5996dkn1r7wxrl9jlr3xbd4y3qs6jl2214plam9ybj";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/Azure/go-ansiterm";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Azure/go-ansiterm";
+      rev = "d6e3b3328b78";
+      sha256 = "010khrkhkf9cxlvvb6ncqv4c1qcdmpbz9jn38g4fxf4xsma8xx1q";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/DataDog/datadog-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/DataDog/datadog-go";
+      rev = "ef3a9daf849d";
+      sha256 = "197w95x7lfz3ba2i7r3b9afl8ky8rkg9q7sx1gk94qw7fdz68hmf";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/Jeffail/gabs";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Jeffail/gabs";
+      rev = "v1.1.0";
+      sha256 = "1yd7z5g0g51z7zk42nz7x7jg47s4a9iz77cgq3215ivaiygn9v3d";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/Masterminds/squirrel";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Masterminds/squirrel";
+      rev = "cebd809c54c4";
+      sha256 = "0xfbxn921h95b5di9cay3bjb8ygam3h718z0plqjdnrqlvqxfbzx";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/Microsoft/go-winio";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Microsoft/go-winio";
+      rev = "v0.4.11";
+      sha256 = "14y1gryr3pb3zy09v2g8dh89m363rfd9sch0wgbabh531hfx72vn";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/NYTimes/gziphandler";
+    fetch = {
+      type = "git";
+      url = "https://github.com/NYTimes/gziphandler";
+      rev = "v1.0.1";
+      sha256 = "0bh6qqz2iyrnxhhj02s8mqayqwqxy182ldxh97q1vg7phlbm52xx";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/Nvveen/Gotty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/Nvveen/Gotty";
+      rev = "cd527374f1e5";
+      sha256 = "1ylvr1p6p036ns3g3wdz8f92f69symshkc8j54fa6gpg4hyk0k6q";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/PuerkitoBio/purell";
+    fetch = {
+      type = "git";
+      url = "https://github.com/PuerkitoBio/purell";
+      rev = "v1.1.0";
+      sha256 = "0vsxyn1fbm7g873b8kf3hcsgqgncb5nmfq3zfsc35a9yhzarka91";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/PuerkitoBio/urlesc";
+    fetch = {
+      type = "git";
+      url = "https://github.com/PuerkitoBio/urlesc";
+      rev = "de5bf2ad4578";
+      sha256 = "0n0srpqwbaan1wrhh2b7ysz543pjs1xw2rghvqyffg9l0g8kzgcw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/SAP/go-hdb";
+    fetch = {
+      type = "git";
+      url = "https://github.com/SAP/go-hdb";
+      rev = "v0.13.1";
+      sha256 = "04ikz63x4dapc8z7mhvk0gkprq7h4jj208vibyhb1s7il7n700wi";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/SermoDigital/jose";
+    fetch = {
+      type = "git";
+      url = "https://github.com/SermoDigital/jose";
+      rev = "v0.9.1";
+      sha256 = "0fc6w0hl9n39ixpayg1j3b4nvnr06bgvhqx5mxgxcydjci5pqi8m";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/The-Cloud-Source/goryman";
+    fetch = {
+      type = "git";
+      url = "https://github.com/The-Cloud-Source/goryman";
+      rev = "c22b6e4a7ac1";
+      sha256 = "1nwi67l0y8vvbchz0ss1lac3m5j93cgld2gnlp0r5dxq8wack267";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/armon/go-metrics";
+    fetch = {
+      type = "git";
+      url = "https://github.com/armon/go-metrics";
+      rev = "f0300d1749da";
+      sha256 = "13l7c35ps0r27vxfil2w0xhhc7w5rh00awvlmn4cz0a937b9ffpv";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/armon/go-radix";
+    fetch = {
+      type = "git";
+      url = "https://github.com/armon/go-radix";
+      rev = "v1.0.0";
+      sha256 = "1m1k0jz9gjfrk4m7hjm7p03qmviamfgxwm2ghakqxw3hdds8v503";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/aryann/difflib";
+    fetch = {
+      type = "git";
+      url = "https://github.com/aryann/difflib";
+      rev = "e206f873d14a";
+      sha256 = "00zb9sx6l6b2zq614x45zlyshl20zjhwfj8r5krw4f9y0mx3n2dm";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/asaskevich/govalidator";
+    fetch = {
+      type = "git";
+      url = "https://github.com/asaskevich/govalidator";
+      rev = "f9ffefc3facf";
+      sha256 = "02rsz7v49in9bmgsjciqcyik9xmy3yfz0znw739ssgy6px00cg04";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/aws/aws-sdk-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/aws/aws-sdk-go";
+      rev = "v1.15.11";
+      sha256 = "0w960w39k3nyc17p1lvd41cls39qwg7kzfm57vfbdb4h1m5sck99";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/beevik/etree";
+    fetch = {
+      type = "git";
+      url = "https://github.com/beevik/etree";
+      rev = "4cd0dd976db8";
+      sha256 = "0cqjpkxkhgiyx8pns7j3dfb278vjwxxrygdiw93chxjzf7s3mh9h";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/beorn7/perks";
+    fetch = {
+      type = "git";
+      url = "https://github.com/beorn7/perks";
+      rev = "3ac7bf7a47d1";
+      sha256 = "1qc3l4r818xpvrhshh1sisc5lvl9479qspcfcdbivdyh0apah83r";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/bitly/go-hostpool";
+    fetch = {
+      type = "git";
+      url = "https://github.com/bitly/go-hostpool";
+      rev = "a3a6125de932";
+      sha256 = "1m82mvnfw6k2ylpn598bcsg8mdgbq4fnsk7yc23hpvps9glsrbb6";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/bmatcuk/doublestar";
+    fetch = {
+      type = "git";
+      url = "https://github.com/bmatcuk/doublestar";
+      rev = "v1.1.1";
+      sha256 = "01fd5j142pgsj5gfba43646aa6vd09fzvjhhik2r30nj4lsyy3z8";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/bmizerany/assert";
+    fetch = {
+      type = "git";
+      url = "https://github.com/bmizerany/assert";
+      rev = "b7ed37b82869";
+      sha256 = "18hy1wyl9zdi7sgxafrn3m7fadh6in0rhhb8l0cvkxqzdl0jcw2s";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/bmizerany/pat";
+    fetch = {
+      type = "git";
+      url = "https://github.com/bmizerany/pat";
+      rev = "6226ea591a40";
+      sha256 = "0qjkm7169y6pybwh0s02fjjk251isa2b367xqfzrwvl6cy4yzfxp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/cenkalti/backoff";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cenkalti/backoff";
+      rev = "v2.0.0";
+      sha256 = "0k4899ifpir6kmfxli8a2xfj5zdh0xb2jd0fq2r38wzd4pk25ipr";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/charlievieth/fs";
+    fetch = {
+      type = "git";
+      url = "https://github.com/charlievieth/fs";
+      rev = "7dc373669fa1";
+      sha256 = "12p9qncm2b0bla9kid13hwhfwglsp7i976ymwrhdd64s3275q09r";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/circonus-labs/circonus-gometrics";
+    fetch = {
+      type = "git";
+      url = "https://github.com/circonus-labs/circonus-gometrics";
+      rev = "v2.2.1";
+      sha256 = "1ni7a5hnw1djap8q33bqdyy0vlw5acps1pjm1kyq5j34rc2bk0bc";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/circonus-labs/circonusllhist";
+    fetch = {
+      type = "git";
+      url = "https://github.com/circonus-labs/circonusllhist";
+      rev = "5eb751da55c6";
+      sha256 = "0p3m6f2cgvmb29h4isqxbfgz2k9lfjkwrgh1npslp4byfmjigzqz";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/cloudfoundry/bosh-cli";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cloudfoundry/bosh-cli";
+      rev = "v5.1.1";
+      sha256 = "19cm5xi1xvjir7ngr7v3hx6ajrd30w7w3ldgr5zvm4m329jazacq";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/cloudfoundry/bosh-utils";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cloudfoundry/bosh-utils";
+      rev = "15c556314b68";
+      sha256 = "03wj1rj7rlnkzx4n93cdyfcmiii0zccxs9g9z0zhmm76mqdhdpmj";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/cloudfoundry/go-socks5";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cloudfoundry/go-socks5";
+      rev = "54f73bdb8a8e";
+      sha256 = "0wji7kpj62x5036927ks2127h3xra3wi2yp6rlr3ahmw5sll0y7p";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/cloudfoundry/socks5-proxy";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cloudfoundry/socks5-proxy";
+      rev = "3659db090cb2";
+      sha256 = "0sb96w1qrxfn6akvxqnilsg2pn211i0a5fl1sdr7pxq995vbc807";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/cockroachdb/cockroach-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cockroachdb/cockroach-go";
+      rev = "31611c0501c8";
+      sha256 = "0z38s4jbdlpyak19ck1b4aqa2g26l34zc3wmnywra3fry23cgajx";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/concourse/baggageclaim";
+    fetch = {
+      type = "git";
+      url = "https://github.com/concourse/baggageclaim";
+      rev = "v1.2.0";
+      sha256 = "0szp201m6bv60ycdm98jh70k62sxlaw40rbg79cgqvmqb334mn2h";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/concourse/dex";
+    fetch = {
+      type = "git";
+      url = "https://github.com/concourse/dex";
+      rev = "f247fc8fa001";
+      sha256 = "0s09i6i41qy0jkiq6351y0aw02kspgcz2sjv1dn7kasb0kxly246";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/concourse/flag";
+    fetch = {
+      type = "git";
+      url = "https://github.com/concourse/flag";
+      rev = "cb47f24fff1c";
+      sha256 = "00rn2lbhc05hsd8hff1jv2f6ybiiaf2wrql8v6kybx7aggby0fc9";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/concourse/go-archive";
+    fetch = {
+      type = "git";
+      url = "https://github.com/concourse/go-archive";
+      rev = "784931698f4f";
+      sha256 = "19cy51yi4sdr3i6agxk0kn0i8lxdcv4hi8wi24wy5nqbpcr5g1mp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/concourse/retryhttp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/concourse/retryhttp";
+      rev = "937335fd9545";
+      sha256 = "00pk1p67ivgafa6mapp5l4niqph819qm4bfv4ywlk6xlnn1l15im";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/containerd/continuity";
+    fetch = {
+      type = "git";
+      url = "https://github.com/containerd/continuity";
+      rev = "508d86ade3c2";
+      sha256 = "0w3250r8l3p2zq61qdgdbf8ms4963sigf1kh66nzs57fgx87bn55";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/coreos/etcd";
+    fetch = {
+      type = "git";
+      url = "https://github.com/coreos/etcd";
+      rev = "v3.2.9";
+      sha256 = "0ia1hp0bln8vwzamkk50xxc4w9s56q1ib05295zaky2clvs7q14l";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/coreos/go-oidc";
+    fetch = {
+      type = "git";
+      url = "https://github.com/coreos/go-oidc";
+      rev = "be73733bb8cc";
+      sha256 = "1n25xfw987z9v9cfa7rn85i43a0gc7kmhy00ni2zgcw085zggj25";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/cppforlife/go-patch";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cppforlife/go-patch";
+      rev = "250da0e0e68c";
+      sha256 = "1c4k7xfggpk48xmianqcnh1cmyx5bda1kz035zaz9qgzzwzsf2r1";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/cppforlife/go-semi-semantic";
+    fetch = {
+      type = "git";
+      url = "https://github.com/cppforlife/go-semi-semantic";
+      rev = "576b6af77ae4";
+      sha256 = "116z6dnavnh7pz4sgi4g1pir5vm0d9rzjb580iysnpg4sdpdx1if";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/davecgh/go-spew";
+    fetch = {
+      type = "git";
+      url = "https://github.com/davecgh/go-spew";
+      rev = "v1.1.1";
+      sha256 = "0hka6hmyvp701adzag2g26cxdj47g21x6jz4sc6jjz1mn59d474y";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/denisenkom/go-mssqldb";
+    fetch = {
+      type = "git";
+      url = "https://github.com/denisenkom/go-mssqldb";
+      rev = "1eb28afdf9b6";
+      sha256 = "1p2x2k7azbp4cwdjn1nv0zzaf0fvxaysnjrlyxskqlm2cq5vp5ab";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/dgrijalva/jwt-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/dgrijalva/jwt-go";
+      rev = "v3.2.0";
+      sha256 = "08m27vlms74pfy5z79w67f9lk9zkx6a9jd68k3c4msxy75ry36mp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/docker/go-connections";
+    fetch = {
+      type = "git";
+      url = "https://github.com/docker/go-connections";
+      rev = "v0.4.0";
+      sha256 = "0mv6f6b5nljc17dmwmc28hc0y11pqglz7x0d2mjrwdmfxf64hwqq";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/docker/go-units";
+    fetch = {
+      type = "git";
+      url = "https://github.com/docker/go-units";
+      rev = "v0.3.3";
+      sha256 = "0npxsb3pp89slwf4a73fxm20hykad8xggij6i6hcd5jy19bjrd93";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/duosecurity/duo_api_golang";
+    fetch = {
+      type = "git";
+      url = "https://github.com/duosecurity/duo_api_golang";
+      rev = "d0530c80e49a";
+      sha256 = "1hzckmawlsf5ds3z4fph0hx2z984vhgvxzg9lhkvx0pkdwys6qb4";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/elazarl/go-bindata-assetfs";
+    fetch = {
+      type = "git";
+      url = "https://github.com/elazarl/go-bindata-assetfs";
+      rev = "v1.0.0";
+      sha256 = "1swfb37g6sga3awvcmxf49ngbpvjv7ih5an9f8ixjqcfcwnb7nzp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/emicklei/go-restful";
+    fetch = {
+      type = "git";
+      url = "https://github.com/emicklei/go-restful";
+      rev = "v2.8.0";
+      sha256 = "1zqcjhg4q7788hyrkhwg4b6r1vc4qnzbw8c5j994mr18x42brxzg";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/fatih/color";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fatih/color";
+      rev = "v1.7.0";
+      sha256 = "0v8msvg38r8d1iiq2i5r4xyfx0invhc941kjrsg5gzwvagv55inv";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/fatih/structs";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fatih/structs";
+      rev = "v1.0.0";
+      sha256 = "040grl40gcqd1y852lnf0l1l5wi73g0crnaihzl0nfsas9ydk3h4";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/felixge/httpsnoop";
+    fetch = {
+      type = "git";
+      url = "https://github.com/felixge/httpsnoop";
+      rev = "v1.0.0";
+      sha256 = "159vm0g0djjynywz4iv0jidlixpja8hjqsrxa4ml5jk9caw4jr6w";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/felixge/tcpkeepalive";
+    fetch = {
+      type = "git";
+      url = "https://github.com/felixge/tcpkeepalive";
+      rev = "5bb0b2dea91e";
+      sha256 = "0cssawmimyv0vpvwcvd51ldczgldh9vaaycs9nxxz4c3q74nsq61";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/fsnotify/fsnotify";
+    fetch = {
+      type = "git";
+      url = "https://github.com/fsnotify/fsnotify";
+      rev = "v1.4.7";
+      sha256 = "07va9crci0ijlivbb7q57d2rz9h27zgn2fsm60spjsqpdbvyrx4g";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/ghodss/yaml";
+    fetch = {
+      type = "git";
+      url = "https://github.com/ghodss/yaml";
+      rev = "bea76d6a4713";
+      sha256 = "1f3hpz8jgflld2z4sgkddlgv0n0az0h7k9ggkxr4byqx5aadwxdv";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-ini/ini";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-ini/ini";
+      rev = "v1.25.4";
+      sha256 = "0b6cql5ripbiyrm18d6bfd1rfjnwcbskppw3d0vb80l0wy72d0c6";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-ldap/ldap";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-ldap/ldap";
+      rev = "v2.5.1";
+      sha256 = "1wf81wy04nhkqs0dg5zkivr4sh37r83bxrfwjz9vr4jq6vmljr3h";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-openapi/jsonpointer";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-openapi/jsonpointer";
+      rev = "52eb3d4b47c6";
+      sha256 = "1ia83hgdsm2gjwcs7c6d4m4m2rv3rfzlq4y08i03y74j98q66x15";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-openapi/jsonreference";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-openapi/jsonreference";
+      rev = "1c6a3fa339f2";
+      sha256 = "14a2l1vz3snw6cfx1x1x3j4gcrksnsmq8lymj1wq4q665q6c1mbm";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-openapi/spec";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-openapi/spec";
+      rev = "f1468acb3b29";
+      sha256 = "1i48dk9ybxscnilal7v9dbqdkm65x5334163axx6hfgly64m47sp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-openapi/swag";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-openapi/swag";
+      rev = "dd0dad036e67";
+      sha256 = "073brnzbsba0npd3ydrdq7vb61mbx5b04nsaf72cs6rz9zdq4h8i";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-sql-driver/mysql";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-sql-driver/mysql";
+      rev = "0b58b37b664c";
+      sha256 = "1dvizip0xzir3gd1ghamfyngwvq5kv7m10d8460fm58g6sy0j512";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/go-test/deep";
+    fetch = {
+      type = "git";
+      url = "https://github.com/go-test/deep";
+      rev = "v1.0.1";
+      sha256 = "0f4rbdl6qmlq4bzh0443i634bm675bbrkyzwp8wkc1yhdl9qsij7";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gobuffalo/packr";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gobuffalo/packr";
+      rev = "v1.13.7";
+      sha256 = "0hs62w1bv96zzfqqmnq18w71v0kmh4qrqpkf2y8qngvwgan761gd";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gocql/gocql";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gocql/gocql";
+      rev = "799fb0373110";
+      sha256 = "011fc33mag1lhkp282yrs2dn1h47r2af8n5zi41y31j0nqplhg6z";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gogo/protobuf";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gogo/protobuf";
+      rev = "v1.1.1";
+      sha256 = "1525pq7r6h3s8dncvq8gxi893p2nq8dxpzvq0nfl5b4p6mq0v1c2";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/golang/glog";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/glog";
+      rev = "23def4e6c14b";
+      sha256 = "0jb2834rw5sykfr937fxi8hxi2zy80sj2bdn9b3jb4b26ksqng30";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/golang/protobuf";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/protobuf";
+      rev = "v1.2.0";
+      sha256 = "0kf4b59rcbb1cchfny2dm9jyznp8ri2hsb14n8iak1q8986xa0ab";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/golang/snappy";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/snappy";
+      rev = "2e65f85255db";
+      sha256 = "05w6mpc4qcy0pv8a2bzng8nf4s5rf5phfang4jwy9rgf808q0nxf";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/google/btree";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/btree";
+      rev = "4030bb1f1f0c";
+      sha256 = "0ba430m9fbnagacp57krgidsyrgp3ycw5r7dj71brgp5r52g82p6";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/google/go-cmp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-cmp";
+      rev = "v0.2.0";
+      sha256 = "1fbv0x27k9sn8svafc0hjwsnckk864lv4yi7bvzrxvmd3d5hskds";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/google/go-github";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-github";
+      rev = "v17.0.0";
+      sha256 = "1kvw95l77a5n5rgal9n1xjh58zxb3a40ij1j722b1h4z8yg9jhg4";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/google/go-querystring";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-querystring";
+      rev = "v1.0.0";
+      sha256 = "0xl12bqyvmn4xcnf8p9ksj9rmnr7s40pvppsdmy8n9bzw1db0iwz";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/google/gofuzz";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/gofuzz";
+      rev = "24818f796faf";
+      sha256 = "0cq90m2lgalrdfrwwyycrrmn785rgnxa3l3vp9yxkvnv88bymmlm";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/google/jsonapi";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/jsonapi";
+      rev = "5d047c6bc66b";
+      sha256 = "04wax1yg54wdghq562zg3vrw31pbkp6n2l7mqd38f1ggblggq3p2";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/googleapis/gnostic";
+    fetch = {
+      type = "git";
+      url = "https://github.com/googleapis/gnostic";
+      rev = "v0.2.0";
+      sha256 = "0yh3ckd7m0r9h50wmxxvba837d0wb1k5yd439zq4p1kpp4390z12";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gopherjs/gopherjs";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gopherjs/gopherjs";
+      rev = "0210a2f0f73c";
+      sha256 = "1n80xjfc1dkxs8h8mkpw83n89wi5n7hzc3rxhwjs76rkxpq3rc9j";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gorilla/context";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gorilla/context";
+      rev = "aed02d124ae4";
+      sha256 = "0x95q86wqbfkjvna1rx5wl4kmqf7l1wm4vkr084lsn6imm3gkkpl";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gorilla/handlers";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gorilla/handlers";
+      rev = "3a5767ca75ec";
+      sha256 = "08nppklvag506541n3li3rad6i8nvyscgbb9wc55vvhhjbf24yqn";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gorilla/mux";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gorilla/mux";
+      rev = "9fa818a44c2b";
+      sha256 = "183s44b76h4w4askbxvdmnzbnc3vkq5glynpssifgbvspdgvgn04";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gorilla/websocket";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gorilla/websocket";
+      rev = "v1.2.0";
+      sha256 = "1bhgs2542qs49p1dafybqxfs2qc072xv41w5nswyrknwyjxxs2a1";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gotestyourself/gotestyourself";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gotestyourself/gotestyourself";
+      rev = "v2.1.0";
+      sha256 = "11k6hmfhaf0qxpddp3i5kfpacdx51q6pv4n1kn3jnf1hjs0yny2k";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gregjones/httpcache";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gregjones/httpcache";
+      rev = "9cad4c3443a7";
+      sha256 = "0wjdwcwqqcx2d5y68qvhg6qyj977il5ijmnn9h9cd6wjbdy0ay6s";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/grpc-ecosystem/go-grpc-prometheus";
+    fetch = {
+      type = "git";
+      url = "https://github.com/grpc-ecosystem/go-grpc-prometheus";
+      rev = "0dafe0d496ea";
+      sha256 = "0jaljs6ah0l1ydq4ldalcl5drd062h64gqm1hqvpwmhzkhn9iclq";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/gtank/cryptopasta";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gtank/cryptopasta";
+      rev = "e7e23673cac3";
+      sha256 = "11kr76xsshj0v9lif4ziiwmgw5cr760wnqcfrv5pf6sms5hzd6km";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hailocab/go-hostpool";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hailocab/go-hostpool";
+      rev = "e80d13ce29ed";
+      sha256 = "05ld4wp3illkbgl043yf8jq9y1ld0zzvrcg8jdij129j50xgfxny";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/consul";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/consul";
+      rev = "v1.2.3";
+      sha256 = "1lyq52qxawk9zkc61rnvqiyk5syrqckrgavzbqqdxj0qp3ljy5wp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/errwrap";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/errwrap";
+      rev = "v1.0.0";
+      sha256 = "0slfb6w3b61xz04r32bi0a1bygc82rjzhqkxj2si2074wynqnr1c";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-cleanhttp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-cleanhttp";
+      rev = "v0.5.0";
+      sha256 = "1mwl96a815x1843pnqn7lk38s05bgn5rdjw57xd46jzr62izcnsq";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-hclog";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-hclog";
+      rev = "e45cbeb79f04";
+      sha256 = "1xl0wfgki910ah3lw0kk0lmgcd8vg41gdhm39mrbyb1n542cwnhc";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-immutable-radix";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-immutable-radix";
+      rev = "v1.0.0";
+      sha256 = "1v3nmsnk1s8bzpclrhirz7iq0g5xxbw9q5gvrg9ss6w9crs72qr6";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-memdb";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-memdb";
+      rev = "1289e7fffe71";
+      sha256 = "1k1bhj54f8d5rj8arw90rhz5q6dxmlzmzwikrmg6k2x9v65x6d0h";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-msgpack";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-msgpack";
+      rev = "fa3f63826f7c";
+      sha256 = "1f6rd6bm2dm2rk46x8cqrxh5nks1gpk6dvvsag7s5pdjgdxy951k";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-multierror";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-multierror";
+      rev = "v1.0.0";
+      sha256 = "00nyn8llqzbfm8aflr9kwsvpzi4kv8v45c141v88xskxp5xf6z49";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-plugin";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-plugin";
+      rev = "a4620f9913d1";
+      sha256 = "0fqb4ibwqihpjm23whm4xj42xg7r7p8jirzl41hwlcj7hvpl51cw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-retryablehttp";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-retryablehttp";
+      rev = "e651d75abec6";
+      sha256 = "1bw09c1q3hlgmp954w9y0xqzb1m82im28z2yfc85hanm3v71f76y";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-rootcerts";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-rootcerts";
+      rev = "6bb64b370b90";
+      sha256 = "1a81fcm1i0ji2iva0dcimiichgwpbcb7lx0vyaks87zj5wf04qy9";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-sockaddr";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-sockaddr";
+      rev = "6d291a969b86";
+      sha256 = "0mqf3r84w368gwhhdyqqjmnmd51p5qfzw63bhcir48clcaldifp3";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-uuid";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-uuid";
+      rev = "v1.0.0";
+      sha256 = "1jflywlani7583qm4ysph40hsgx3n66n5zr2k84i057fmwa1ypfy";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/go-version";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/go-version";
+      rev = "v1.0.0";
+      sha256 = "1v0kx37kfgapbs9aw85caafcg4aijkx4ak14l5lc3dvh0yk7gbya";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/golang-lru";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/golang-lru";
+      rev = "v0.5.0";
+      sha256 = "12k2cp2k615fjvfa5hyb9k2alian77wivds8s65diwshwv41939f";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/hcl";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/hcl";
+      rev = "v1.0.0";
+      sha256 = "0q6ml0qqs0yil76mpn4mdx4lp94id8vbv575qm60jzl1ijcl5i66";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/memberlist";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/memberlist";
+      rev = "v0.1.0";
+      sha256 = "144llcb9k44bcq46gb554r0z44n33ray2kmpkpg3lfk12dcbfwwk";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/serf";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/serf";
+      rev = "v0.8.1";
+      sha256 = "1arakjvhyasrk52vhxas2ghlrby3i3wj59r7sjrkbpln2cdbqnlx";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault";
+      rev = "v0.10.4";
+      sha256 = "1f11arvj7zp8wwkvv3nn7kyga0ci8psdif6djrnzwjksskdgdbx5";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/vault-plugin-secrets-kv";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/vault-plugin-secrets-kv";
+      rev = "5a464a61f7de";
+      sha256 = "1knln6bxk1h55ksihqlc9llv28gzpyfvvvz81pii1wvsd57lhf5j";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hashicorp/yamux";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hashicorp/yamux";
+      rev = "7221087c3d28";
+      sha256 = "0z720bzymfd0yyramjksh43hk4hynd5hs59mjsp5gx5kpdmsl15z";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/howeyc/gopass";
+    fetch = {
+      type = "git";
+      url = "https://github.com/howeyc/gopass";
+      rev = "bf9dde6d0d2c";
+      sha256 = "1jxzyfnqi0h1fzlsvlkn10bncic803bfhslyijcxk55mgh297g45";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/hpcloud/tail";
+    fetch = {
+      type = "git";
+      url = "https://github.com/hpcloud/tail";
+      rev = "v1.0.0";
+      sha256 = "1njpzc0pi1acg5zx9y6vj9xi6ksbsc5d387rd6904hy6rh2m6kn0";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/imdario/mergo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/imdario/mergo";
+      rev = "v0.3.6";
+      sha256 = "1lbzy8p8wv439sqgf0n21q52flf2wbamp6qa1jkyv6an0nc952q7";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/inconshreveable/go-update";
+    fetch = {
+      type = "git";
+      url = "https://github.com/inconshreveable/go-update";
+      rev = "8152e7eb6ccf";
+      sha256 = "07czhspakpi7al004rm669cmf4h5l0vnygsm11280nkfn2zxqdi3";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/inconshreveable/mousetrap";
+    fetch = {
+      type = "git";
+      url = "https://github.com/inconshreveable/mousetrap";
+      rev = "v1.0.0";
+      sha256 = "1mn0kg48xkd74brf48qf5hzp0bc6g8cf5a77w895rl3qnlpfw152";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/influxdata/influxdb";
+    fetch = {
+      type = "git";
+      url = "https://github.com/influxdata/influxdb";
+      rev = "v1.6.1";
+      sha256 = "1qdks06xddf2vjvldhvh140xp41dricx5kjmjlw2xla6rdgkq5rp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/jefferai/jsonx";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jefferai/jsonx";
+      rev = "9cc31c3135ee";
+      sha256 = "14zdf15q9g13vaccs5l4krdb409k1p188ysm7s25fi04dx8sca5h";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/jessevdk/go-flags";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jessevdk/go-flags";
+      rev = "v1.4.0";
+      sha256 = "0algnnigph27spgn655zm4723yfjxjjvlf4k14z9drj3682df25a";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/jmespath/go-jmespath";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jmespath/go-jmespath";
+      rev = "0b12d6b521d8";
+      sha256 = "1vv6hph8j6xgv7gwl9vvhlsaaqsm22sxxqmgmldi4v11783pc1ld";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/jonboulle/clockwork";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jonboulle/clockwork";
+      rev = "bcac9884e750";
+      sha256 = "1a732411y26arr0pq9j5rfkyql7rqxbkanjs4m59hil8cx8mb068";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/json-iterator/go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/json-iterator/go";
+      rev = "v1.1.5";
+      sha256 = "11wn4hpmrs8bmpvd93wqk49jfbbgylakhi35f9k5qd7jd479ci4s";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/jtolds/gls";
+    fetch = {
+      type = "git";
+      url = "https://github.com/jtolds/gls";
+      rev = "v4.2.1";
+      sha256 = "1vm37pvn0k4r6d3m620swwgama63laz8hhj3pyisdhxwam4m2g1h";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/juju/ratelimit";
+    fetch = {
+      type = "git";
+      url = "https://github.com/juju/ratelimit";
+      rev = "v1.0.1";
+      sha256 = "0ppwvwbh9jdpdk4f9924vw373cpfz5g5ad10c707p22a984vanrz";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/keybase/go-crypto";
+    fetch = {
+      type = "git";
+      url = "https://github.com/keybase/go-crypto";
+      rev = "0b2a91ace448";
+      sha256 = "18zp37viy9c8k7ryw6rjjixh5c1cpy2pxdlb3dns6rj08ff6bfam";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/kr/pretty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/pretty";
+      rev = "v0.1.0";
+      sha256 = "18m4pwg2abd0j9cn5v3k2ksk9ig4vlwxmlw9rrglanziv9l967qp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/kr/pty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/pty";
+      rev = "v1.1.2";
+      sha256 = "1jhi5g23xsrqkfjg9a7l7rqzgx2mlf2w11892nng9p9f7xp55k6h";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/kr/text";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kr/text";
+      rev = "v0.1.0";
+      sha256 = "1gm5bsl01apvc84bw06hasawyqm4q84vx1pm32wr9jnd7a8vjgj1";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/krishicks/yaml-patch";
+    fetch = {
+      type = "git";
+      url = "https://github.com/krishicks/yaml-patch";
+      rev = "v0.0.10";
+      sha256 = "1823ncfs8vp25vs0h0wfsa3fjbzsnjqkrqryg0xssb9mvk9hj8zk";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/kylelemons/godebug";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kylelemons/godebug";
+      rev = "eadb3ce320cb";
+      sha256 = "0yw1hpymsg6wrdn363akbdcr049hi02pqhzjk1dbij4q3k9ws60b";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/lann/builder";
+    fetch = {
+      type = "git";
+      url = "https://github.com/lann/builder";
+      rev = "47ae307949d0";
+      sha256 = "1kg9jy1rciznj627hafpq2mi7hr5d3ssgqcpwrm3bnlk9sqnydil";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/lann/ps";
+    fetch = {
+      type = "git";
+      url = "https://github.com/lann/ps";
+      rev = "62de8c46ede0";
+      sha256 = "10yhcyymypvdiiipchsp80jbglk8c4r7lq7h54v9f4mxmvz6xgf7";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/lib/pq";
+    fetch = {
+      type = "git";
+      url = "https://github.com/lib/pq";
+      rev = "90697d60dd84";
+      sha256 = "0hb4bfsk8g5473yzbf3lzrb373xicakjznkf0v085xgimz991i9r";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mailru/easyjson";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mailru/easyjson";
+      rev = "60711f1a8329";
+      sha256 = "0234jp6134wkihdpdwq1hvzqblgl5khc1wp6dyi2h0hgh88bhdk1";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mattn/go-colorable";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-colorable";
+      rev = "v0.0.9";
+      sha256 = "1nwjmsppsjicr7anq8na6md7b1z84l9ppnlr045hhxjvbkqwalvx";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mattn/go-isatty";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-isatty";
+      rev = "v0.0.3";
+      sha256 = "06w45aqz2a6yrk25axbly2k5wmsccv8cspb94bfmz4izvw8h927n";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mattn/go-runewidth";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-runewidth";
+      rev = "v0.0.3";
+      sha256 = "0lc39b6xrxv7h3v3y1kgz49cgi5qxwlygs715aam6ba35m48yi7g";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mattn/go-sqlite3";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mattn/go-sqlite3";
+      rev = "3fb7a0e792ed";
+      sha256 = "170h61ml95i55w6s6f9pm19s6z3ayi1pp5jwv0jc6qn1l8pz14sp";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/matttproud/golang_protobuf_extensions";
+    fetch = {
+      type = "git";
+      url = "https://github.com/matttproud/golang_protobuf_extensions";
+      rev = "fc2b8d3a73c4";
+      sha256 = "0ajg41h6402big484drvm72wvid1af2sffw0qkzbmpy04lq68ahj";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mgutz/ansi";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mgutz/ansi";
+      rev = "9520e82c474b";
+      sha256 = "00bz22314j26736w1f0q4jy9d9dfaml17vn890n5zqy3cmvmww1j";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/miekg/dns";
+    fetch = {
+      type = "git";
+      url = "https://github.com/miekg/dns";
+      rev = "v1.0.8";
+      sha256 = "1vmgkpmwlqg6pwrpvjbn4h4al6af5fjvwwnacyv18hvlfd3fyfmx";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mitchellh/copystructure";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/copystructure";
+      rev = "v1.0.0";
+      sha256 = "05njg92w1088v4yl0js0zdrpfq6k37i9j14mxkr3p90p5yd9rrrr";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mitchellh/go-homedir";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/go-homedir";
+      rev = "v1.0.0";
+      sha256 = "0f0z0aa4wivk4z1y503dmnw0k0g0g403dly8i4q263gfshs82sbq";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mitchellh/go-testing-interface";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/go-testing-interface";
+      rev = "v1.0.0";
+      sha256 = "1dl2js8di858bawg7dadlf1qjpkl2g3apziihjyf5imri3znyfpw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mitchellh/mapstructure";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/mapstructure";
+      rev = "f15292f7a699";
+      sha256 = "0zm3nhdvmj3f8q0vg2sjfw1sm3pwsw0ggz501awz95w99664a8al";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/mitchellh/reflectwalk";
+    fetch = {
+      type = "git";
+      url = "https://github.com/mitchellh/reflectwalk";
+      rev = "v1.0.0";
+      sha256 = "0wzkp0fdx22n8f7y9y37dgmnlrlfsv9zjdb48cbx7rsqsbnny7l0";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/modern-go/concurrent";
+    fetch = {
+      type = "git";
+      url = "https://github.com/modern-go/concurrent";
+      rev = "bacd9c7ef1dd";
+      sha256 = "0s0fxccsyb8icjmiym5k7prcqx36hvgdwl588y0491gi18k5i4zs";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/modern-go/reflect2";
+    fetch = {
+      type = "git";
+      url = "https://github.com/modern-go/reflect2";
+      rev = "v1.0.1";
+      sha256 = "06a3sablw53n1dqqbr2f53jyksbxdmmk8axaas4yvnhyfi55k4lf";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/nu7hatch/gouuid";
+    fetch = {
+      type = "git";
+      url = "https://github.com/nu7hatch/gouuid";
+      rev = "179d4d0c4d8d";
+      sha256 = "1isyfix5w1wm26y3a15ha3nnpsxqaxz5ngq06hnh6c6y0inl2fwj";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/oklog/run";
+    fetch = {
+      type = "git";
+      url = "https://github.com/oklog/run";
+      rev = "v1.0.0";
+      sha256 = "1pbjza4claaj95fpqvvfrysvs10y7dm0pl6qr5lzh6qy1vnhmcgw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/ginkgo";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/ginkgo";
+      rev = "v1.6.0";
+      sha256 = "0x0gc89vgq38xhgmi2h22bhr73cf2gmk42g89nz89k8dgg9hhr25";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/onsi/gomega";
+    fetch = {
+      type = "git";
+      url = "https://github.com/onsi/gomega";
+      rev = "v1.4.2";
+      sha256 = "0f1lpgdcfan3bj545xjrlkdkmi7g0l8gn82gsxay1x6rsqv6nl0b";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/opencontainers/go-digest";
+    fetch = {
+      type = "git";
+      url = "https://github.com/opencontainers/go-digest";
+      rev = "v1.0.0-rc1";
+      sha256 = "01gc7fpn8ax429024p2fcx3yb18axwz5bjf2hqxlii1jbsgw4bh9";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/opencontainers/image-spec";
+    fetch = {
+      type = "git";
+      url = "https://github.com/opencontainers/image-spec";
+      rev = "v1.0.1";
+      sha256 = "03dvbj3dln8c55v9gp79mgmz2yi2ws3r08iyz2fk41y3i22iaw1q";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/opencontainers/runc";
+    fetch = {
+      type = "git";
+      url = "https://github.com/opencontainers/runc";
+      rev = "v0.1.1";
+      sha256 = "09fm7f1k4lvx8v3crqb0cli1x2brlz8ka7f7qa8d2sb6ln58h7w7";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/ory/dockertest";
+    fetch = {
+      type = "git";
+      url = "https://github.com/ory/dockertest";
+      rev = "v3.3.2";
+      sha256 = "1887q9a8i9a4bchhbsl0h6yj250qs8k5qqkxfv16l1h7hq9d6jxv";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/otiai10/copy";
+    fetch = {
+      type = "git";
+      url = "https://github.com/otiai10/copy";
+      rev = "7e9a647135a1";
+      sha256 = "1fpjyk6zrcdwgw3w93v3sb4xf0gq8w5py6vvlljxgf4gi7k96klj";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/otiai10/mint";
+    fetch = {
+      type = "git";
+      url = "https://github.com/otiai10/mint";
+      rev = "v1.2.1";
+      sha256 = "1bb9lxhqcrky2cy70ngl33m9xx2jg8d0y89knfgsaqsm4llq8yxa";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/papertrail/remote_syslog2";
+    fetch = {
+      type = "git";
+      url = "https://github.com/papertrail/remote_syslog2";
+      rev = "5bae4a1ac1c2";
+      sha256 = "0ic60j8h31mrydnwxrlhzr0086mj6hg7mb244ngkj50nbxliha9j";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/pascaldekloe/goe";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pascaldekloe/goe";
+      rev = "57f6aae5913c";
+      sha256 = "1dqd3mfb4z2vmv6pg6fhgvfc53vhndk24wcl9lj1rz02n6m279fq";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/patrickmn/go-cache";
+    fetch = {
+      type = "git";
+      url = "https://github.com/patrickmn/go-cache";
+      rev = "v2.1.0";
+      sha256 = "10020inkzrm931r4bixf8wqr9n39wcrb78vfyxmbvjavvw4zybgs";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/peterbourgon/diskv";
+    fetch = {
+      type = "git";
+      url = "https://github.com/peterbourgon/diskv";
+      rev = "v2.0.1";
+      sha256 = "1mxpa5aad08x30qcbffzk80g9540wvbca4blc1r2qyzl65b8929b";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/peterhellberg/link";
+    fetch = {
+      type = "git";
+      url = "https://github.com/peterhellberg/link";
+      rev = "v1.0.0";
+      sha256 = "06wvmh63zk9wj0879k4g4bia68pwkwdbhgyv9xahc6fglw8xzaiq";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/pkg/errors";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pkg/errors";
+      rev = "v0.8.0";
+      sha256 = "001i6n71ghp2l6kdl3qq1v2vmghcz3kicv9a5wgcihrzigm75pp5";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/pkg/term";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pkg/term";
+      rev = "bffc007b7fd5";
+      sha256 = "0c9xnx7dyw7j890nm9av5fjpqjb129z7vbg3lw554vwnckc84x54";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/pmezard/go-difflib";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pmezard/go-difflib";
+      rev = "v1.0.0";
+      sha256 = "0c1cn55m4rypmscgf0rrb88pn58j3ysvc2d0432dp3c6fqg6cnzw";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/pquerna/cachecontrol";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pquerna/cachecontrol";
+      rev = "c97913dcbd76";
+      sha256 = "084vvmlfzk2hv3lbsv7lzqijnh3c5raiz4plk06z6rj5kc92pzjg";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/prometheus/client_golang";
+    fetch = {
+      type = "git";
+      url = "https://github.com/prometheus/client_golang";
+      rev = "v0.9.0-pre1";
+      sha256 = "1djwz6shmyx5kbp9b1pim3kncq2jwn3qhbx4b0b4lq7msww76hpz";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/prometheus/client_model";
+    fetch = {
+      type = "git";
+      url = "https://github.com/prometheus/client_model";
+      rev = "fa8ad6fec335";
+      sha256 = "11a7v1fjzhhwsl128znjcf5v7v6129xjgkdpym2lial4lac1dhm9";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/prometheus/common";
+    fetch = {
+      type = "git";
+      url = "https://github.com/prometheus/common";
+      rev = "49fee292b27b";
+      sha256 = "01vcjzkxs34yyy402rsbxw3md7ia85ls9yzsxhgddcisa3mq23cj";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/prometheus/procfs";
+    fetch = {
+      type = "git";
+      url = "https://github.com/prometheus/procfs";
+      rev = "a1dba9ce8bae";
+      sha256 = "1k2460bjzsm238sqx7wi42bym5bk7ybdr4qadk9szdbv65hh8vf6";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/russellhaering/goxmldsig";
+    fetch = {
+      type = "git";
+      url = "https://github.com/russellhaering/goxmldsig";
+      rev = "eaac44c63fe0";
+      sha256 = "0qw6f9dw4v0vab4fwawmfrlppd31z03jpkvpd8m3l45v8j3la2k4";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/ryanuber/go-glob";
+    fetch = {
+      type = "git";
+      url = "https://github.com/ryanuber/go-glob";
+      rev = "256dc444b735";
+      sha256 = "07rsd7hranghwc68ib0r2zxd9d5djanzjvd84j9dgj3wqsyg5mi2";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/satori/go.uuid";
+    fetch = {
+      type = "git";
+      url = "https://github.com/satori/go.uuid";
+      rev = "v1.2.0";
+      sha256 = "1j4s5pfg2ldm35y8ls8jah4dya2grfnx2drb4jcbjsyrp4cm5yfb";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/sean-/seed";
+    fetch = {
+      type = "git";
+      url = "https://github.com/sean-/seed";
+      rev = "e2103e2c3529";
+      sha256 = "0glir8jxi1w7aga2jwdb63pp1h8q4whknili7xixsqzwyy716125";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/sirupsen/logrus";
+    fetch = {
+      type = "git";
+      url = "https://github.com/sirupsen/logrus";
+      rev = "v1.0.6";
+      sha256 = "029irw2lsbqi944gdrbkwdw0m2794sqni4g21gsnmz142hbzds8c";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/skratchdot/open-golang";
+    fetch = {
+      type = "git";
+      url = "https://github.com/skratchdot/open-golang";
+      rev = "75fb7ed4208c";
+      sha256 = "1b67imqbsdvg19vif1q1dfmapxy3v2anagacbql95fwnnw0v8jga";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/smartystreets/assertions";
+    fetch = {
+      type = "git";
+      url = "https://github.com/smartystreets/assertions";
+      rev = "7c9eb446e3cf";
+      sha256 = "1dix6qgaj6kw38hicy3zs3lvacl1kn0n267b3xw0vvdkqf1v0395";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/smartystreets/goconvey";
+    fetch = {
+      type = "git";
+      url = "https://github.com/smartystreets/goconvey";
+      rev = "ef6db91d284a";
+      sha256 = "16znlpsms8z2qc3airawyhzvrzcp70p9bx375i19bg489hgchxb7";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/spf13/cobra";
+    fetch = {
+      type = "git";
+      url = "https://github.com/spf13/cobra";
+      rev = "v0.0.3";
+      sha256 = "1q1nsx05svyv9fv3fy6xv6gs9ffimkyzsfm49flvl3wnvf1ncrkd";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/spf13/pflag";
+    fetch = {
+      type = "git";
+      url = "https://github.com/spf13/pflag";
+      rev = "v1.0.3";
+      sha256 = "1cj3cjm7d3zk0mf1xdybh0jywkbbw7a6yr3y22x9sis31scprswd";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/stretchr/testify";
+    fetch = {
+      type = "git";
+      url = "https://github.com/stretchr/testify";
+      rev = "v1.2.2";
+      sha256 = "0dlszlshlxbmmfxj5hlwgv3r22x0y1af45gn1vd198nvvs3pnvfs";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/tedsuo/ifrit";
+    fetch = {
+      type = "git";
+      url = "https://github.com/tedsuo/ifrit";
+      rev = "bea94bb476cc";
+      sha256 = "15rn07rayw0qdjglnldfx3ld4nf1rwx97bk5jzz3w2x32nmgw5pv";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/tedsuo/rata";
+    fetch = {
+      type = "git";
+      url = "https://github.com/tedsuo/rata";
+      rev = "07d200713958";
+      sha256 = "0yvkp0v3a68z85ihy6y2x22rz74xdv95h0bfj4l69d647ppk5f8c";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/tv42/httpunix";
+    fetch = {
+      type = "git";
+      url = "https://github.com/tv42/httpunix";
+      rev = "b75d8614f926";
+      sha256 = "1sd9nnyyjm7n96fa18l0shlnapld4m0yj5ij2ba0l9yaaa2byqm9";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/vito/go-interact";
+    fetch = {
+      type = "git";
+      url = "https://github.com/vito/go-interact";
+      rev = "fa338ed9e9ec";
+      sha256 = "1ic571j1jyzkkdnf6il1358wyf6cjqynax80gf6y1qsn2iz4isry";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/vito/go-sse";
+    fetch = {
+      type = "git";
+      url = "https://github.com/vito/go-sse";
+      rev = "fd69d275caac";
+      sha256 = "0jnnlzji2xzvic0lmbv1ng92xs3pr9nnbxsmadshm6xwfxfbifi3";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/vito/houdini";
+    fetch = {
+      type = "git";
+      url = "https://github.com/vito/houdini";
+      rev = "8dda540e3245";
+      sha256 = "0zlxk2ww97xi6yqcmqfhsmx3p9rdlcihs6nm3b6yaziphbskxhz7";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/vito/twentythousandtonnesofcrudeoil";
+    fetch = {
+      type = "git";
+      url = "https://github.com/vito/twentythousandtonnesofcrudeoil";
+      rev = "3b21ad808fcb";
+      sha256 = "0c0plr8ak1glib2khsflcy1vqxcffb38rpghrpx6y98wkaln8szg";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/crypto";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/crypto";
+      rev = "7c1a557ab941";
+      sha256 = "1f1q9mby8m7ws3gbj90v0prhnf4g2sgf74azmw31kzwd6azlar3m";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/net";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/net";
+      rev = "49bb7cea24b1";
+      sha256 = "111q4qm3hcjvzvyv9y5rz8ydnyg48rckcygxqy6gv63q618wz6gn";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/oauth2";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/oauth2";
+      rev = "d2e6202438be";
+      sha256 = "0wbn75fd10485nb93bm4kqldqifdim5xqy4v7r5sdvimvf3fyhn7";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/sync";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sync";
+      rev = "1d60e4601c6f";
+      sha256 = "046jlanz2lkxq1r57x9bl6s4cvfqaic6p2xybsj8mq1120jv4rs6";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/sys";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sys";
+      rev = "4497e2df6f9e";
+      sha256 = "028qmbfmy84pl7wmjgvrv1x7x7nzv3qr9w7vcnrcparr43k7415s";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/text";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/text";
+      rev = "v0.3.0";
+      sha256 = "0r6x6zjzhr8ksqlpiwm5gdd7s209kwk5p4lw54xjvz10cs3qlq19";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/time";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/time";
+      rev = "fbb02b2291d2";
+      sha256 = "0jjqcv6rzihlgg4i797q80g1f6ch5diz2kxqh6488gwkb6nds4h4";
+    };
+  }
+
+  {
+    goPackagePath = "google.golang.org/appengine";
+    fetch = {
+      type = "git";
+      url = "https://github.com/golang/appengine";
+      rev = "267c27e74922";
+      sha256 = "02ipvy617ivmdl1yrlphnfhjd4g2mrcbdggnh902zj0zb1wwrmdk";
+    };
+  }
+
+  {
+    goPackagePath = "google.golang.org/genproto";
+    fetch = {
+      type = "git";
+      url = "https://github.com/google/go-genproto";
+      rev = "411e09b969b1";
+      sha256 = "1hkmlw5gaypwjqv25c2s3i3dsdg9fsi2iychx9bf9n0rzqmi0hjz";
+    };
+  }
+
+  {
+    goPackagePath = "google.golang.org/grpc";
+    fetch = {
+      type = "git";
+      url = "https://github.com/grpc/grpc-go";
+      rev = "0e8b58d22f34";
+      sha256 = "099vj3h0impgs0nrfp83ksbgfpj607ixa8gglh3i13x6nszdh10d";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/airbrake/gobrake.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/airbrake/gobrake.v2";
+      rev = "v2.0.9";
+      sha256 = "1x06f7n7qlyzqgyz0sdfcidf3w4ldn6zs6qx2mhibggk2z4whcjw";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/asn1-ber.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/asn1-ber.v1";
+      rev = "4e86f4367175";
+      sha256 = "13p8s74kzklb5lklfpxwxb78rknihawv1civ4s9bfqx565010fwk";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/check.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/check.v1";
+      rev = "788fd7840127";
+      sha256 = "0v3bim0j375z81zrpr5qv42knqs0y2qv2vkjiqi5axvb78slki1a";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/cheggaaa/pb.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/cheggaaa/pb.v1";
+      rev = "v1.0.25";
+      sha256 = "0vxqiw6f3xyv0zy3g4lksf8za0z8i0hvfpw92hqimsy84f79j3dp";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/fsnotify.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/fsnotify.v1";
+      rev = "v1.4.7";
+      sha256 = "07va9crci0ijlivbb7q57d2rz9h27zgn2fsm60spjsqpdbvyrx4g";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/gemnasium/logrus-airbrake-hook.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/gemnasium/logrus-airbrake-hook.v2";
+      rev = "v2.1.2";
+      sha256 = "0sbg0dn6cysmf8f2bi209jwl4jnpiwp4rdghnxlzirw3c32ms5y5";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/inf.v0";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/inf.v0";
+      rev = "v0.9.1";
+      sha256 = "00k5iqjcp371fllqxncv7jkf80hn1zww92zm78cclbcn4ybigkng";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/ldap.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/ldap.v2";
+      rev = "v2.3.0";
+      sha256 = "16y6r60qgf2d3dwk21i11qsb8wlg7pkics1gk8jrhx3v978rybkk";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/mgo.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/mgo.v2";
+      rev = "9856a29383ce";
+      sha256 = "1gfbcmvpwwf1lydxj3g42wv2g9w3pf0y02igqk4f4f21h02sazkw";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/square/go-jose.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/square/go-jose.v2";
+      rev = "v2.1.8";
+      sha256 = "13j9w236sv10rr1bqg3d4kfv0pgjqsjdpy50zk9adkn3dl08dlzz";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/tomb.v1";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/tomb.v1";
+      rev = "dd632973f1e7";
+      sha256 = "1lqmq1ag7s4b3gc3ddvr792c5xb5k6sfn0cchr3i2s7f1c231zjv";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/vmihailenco/msgpack.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/vmihailenco/msgpack.v2";
+      rev = "v2.9.1";
+      sha256 = "0ah9j7i97ifyqhiscq8d43gcrhksb3bx83s2p1nyfi1bxw78jwfi";
+    };
+  }
+
+  {
+    goPackagePath = "gopkg.in/yaml.v2";
+    fetch = {
+      type = "git";
+      url = "https://gopkg.in/yaml.v2";
+      rev = "v2.2.1";
+      sha256 = "0dwjrs2lp2gdlscs7bsrmyc5yf6mm4fvgw71bzr9mv2qrd2q73s1";
+    };
+  }
+
+  {
+    goPackagePath = "gotest.tools";
+    fetch = {
+      type = "git";
+      url = "https://github.com/gotestyourself/gotest.tools";
+      rev = "v2.1.0";
+      sha256 = "11k6hmfhaf0qxpddp3i5kfpacdx51q6pv4n1kn3jnf1hjs0yny2k";
+    };
+  }
+
+  {
+    goPackagePath = "k8s.io/api";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kubernetes/api";
+      rev = "218912509d74";
+      sha256 = "076jca9c4rsg2kwjwv4kr6qgpbj4w1z0xprkxz5f5glxjnffdifk";
+    };
+  }
+
+  {
+    goPackagePath = "k8s.io/apimachinery";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kubernetes/apimachinery";
+      rev = "18a564baac72";
+      sha256 = "0x6sxr79rmnjyk0m53n66xr58xb8mza716jdn9f0djjwd10d1p1i";
+    };
+  }
+
+  {
+    goPackagePath = "k8s.io/client-go";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kubernetes/client-go";
+      rev = "72e1c2a1ef30";
+      sha256 = "0k0143mipngkwlnih7g6mfxsfpkh8n7nggw5wd8n4w23ryj17bq0";
+    };
+  }
+
+  {
+    goPackagePath = "k8s.io/kube-openapi";
+    fetch = {
+      type = "git";
+      url = "https://github.com/kubernetes/kube-openapi";
+      rev = "e3762e86a74c";
+      sha256 = "1n9j08dwnj77iflzj047hrk0zg6nh1m4a5pljjdsvvf3xgka54pz";
+    };
+  }
+]
diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
new file mode 100644
index 000000000000..5048134fc113
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/default.nix
@@ -0,0 +1,75 @@
+{
+  callPackage,
+  clang,
+  fetchgit,
+  go,
+  go-bindata,
+  iptables,
+  runCommand,
+  runc,
+  stdenv,
+
+  extractDir ? "/tmp/gdn-assets",
+}:
+
+let
+  version = "1.16.6";
+
+  garden_src = fetchgit {
+    rev = "v${version}";
+    url = "https://github.com/cloudfoundry/garden-runc-release.git";
+    sha256 = "0470f3bxsqdy6npvpa87ga74s7h7955g9fdkb9g8gxh0mm6jxqqg";
+    deepClone = true;
+  };
+
+  nstar = callPackage ./nstar.nix { inherit garden_src; };
+  init = callPackage ./init.nix { inherit garden_src; };
+  grootfs = callPackage ./grootfs/default.nix {};
+
+  gdn =
+    stdenv.mkDerivation rec {
+      name = "garden-runc";
+      version = "0.0.1";
+      src = garden_src;
+
+      nativeBuildInputs = [ clang go-bindata go ];
+      buildInputs = [ init nstar runc iptables ];
+      goPackagePath = "code.cloudfoundry.org/guardian";
+      buildFlags = [ "-tags daemon" ];
+      dontInstall = true;
+
+      preBuild = ''
+        LINUX_ASSETS=$PWD/linux
+        mkdir -p $LINUX_ASSETS/bin
+        mkdir -p $LINUX_ASSETS/sbin
+        export GOPATH=$GOPATH:$PWD
+
+        go install code.cloudfoundry.org/guardian/cmd/dadoo
+        cp bin/dadoo "$LINUX_ASSETS/bin"
+
+        cp -aL ${iptables}/bin/iptables $LINUX_ASSETS/sbin
+        cp -aL ${iptables}/bin/iptables-restore $LINUX_ASSETS/sbin
+
+        cp ${grootfs}/bin/* $LINUX_ASSETS/bin
+        cp ${init}/bin/* $LINUX_ASSETS/bin
+        cp ${nstar}/bin/* $LINUX_ASSETS/bin
+        cp ${runc}/bin/* $LINUX_ASSETS/bin
+
+        go-bindata -nomemcopy -pkg bindata -o src/code.cloudfoundry.org/guardian/bindata/bindata.go linux/...
+        go build -tags daemon -o $out/bin/gdn code.cloudfoundry.org/guardian/cmd/gdn
+
+        cp -r $LINUX_ASSETS/. $out/assets
+      '';
+    };
+in
+runCommand "wrapped-garden-runc" {
+  inherit extractDir;
+  passthru = { inherit gdn; };
+} ''
+  mkdir -p $out/bin
+  cat >$out/bin/gdn <<EOF
+  #!${stdenv.shell} -e
+  exec ${gdn}/bin/gdn "\$@" --assets-dir=$extractDir
+  EOF
+  chmod +x $out/bin/gdn
+''
diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/default.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/default.nix
new file mode 100644
index 000000000000..5e6608b2be3c
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/default.nix
@@ -0,0 +1,23 @@
+# This file was generated by https://github.com/kamilchm/go2nix v1.2.1
+{ stdenv, buildGoPackage, fetchgit, fetchhg, fetchbzr, fetchsvn }:
+
+buildGoPackage rec {
+  name = "grootfs-unstable-${version}";
+  version = "2018-07-10";
+  rev = "600df5a80cf64b7f85abd5930e772e602df6be41";
+
+  goPackagePath = "code.cloudfoundry.org/grootfs";
+
+  src = fetchgit {
+    inherit rev;
+    url = "https://github.com/cloudfoundry/grootfs";
+    sha256 = "1jixzhz85qj7whwa66bx1qm1nzs8shddbqa58ss8hdgkfa53hljk";
+  };
+
+  goDeps = ./deps.nix;
+
+  # TODO: add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
+  meta = {
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/deps.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/deps.nix
new file mode 100644
index 000000000000..3ba1d12a8048
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/grootfs/deps.nix
@@ -0,0 +1,3 @@
+# This file was generated by https://github.com/kamilchm/go2nix v1.2.1
+[
+]
diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/init.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/init.nix
new file mode 100644
index 000000000000..8450ceef0c11
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/init.nix
@@ -0,0 +1,27 @@
+{ stdenv, glibc, garden_src }:
+
+stdenv.mkDerivation {
+  name = "init";
+  version = "0.0.1";
+  src = garden_src;
+
+  buildInputs = [ glibc.static ];
+
+  postUnpack = ''
+    export sourceRoot=$sourceRoot/src/code.cloudfoundry.org/guardian/cmd/init
+  '';
+
+  buildPhase = ''
+    gcc -static -o init *.c
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv init $out/bin/
+  '';
+
+  meta = {
+    platforms = stdenv.lib.platforms.linux;
+  };
+
+}
diff --git a/pkgs/development/tools/continuous-integration/concourse/garden-runc/nstar.nix b/pkgs/development/tools/continuous-integration/concourse/garden-runc/nstar.nix
new file mode 100644
index 000000000000..6dd999b92fc7
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/garden-runc/nstar.nix
@@ -0,0 +1,27 @@
+{
+  garden_src,
+  glibc,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  name = "nstar";
+  version = "0.0.1";
+  src = garden_src;
+
+  buildInputs = [ glibc.static ];
+
+  postUnpack = ''
+    export sourceRoot=$sourceRoot/src/code.cloudfoundry.org/guardian/rundmc/nstar
+  '';
+
+  installPhase = ''
+    mkdir -p $out/bin
+    mv nstar "$out/bin"
+  '';
+
+  meta = {
+    platforms = stdenv.lib.platforms.linux;
+  };
+
+}
diff --git a/pkgs/development/tools/go-packr/default.nix b/pkgs/development/tools/go-packr/default.nix
new file mode 100644
index 000000000000..9e49fcf9bc4c
--- /dev/null
+++ b/pkgs/development/tools/go-packr/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, buildGoPackage, fetchgit }:
+
+buildGoPackage rec {
+  name = "go-packr-${version}";
+  version = "v1.13.7";
+  rev = "5a2cbb54c4e7d482e3f518c56f1f86f133d5204f";
+
+  goPackagePath = "github.com/gobuffalo/packr";
+
+  goDeps = ./deps.nix;
+
+  src = fetchgit {
+    inherit rev;
+    url = "https://github.com/gobuffalo/packr";
+    sha256 = "0hs62w1bv96zzfqqmnq18w71v0kmh4qrqpkf2y8qngvwgan761gd";
+  };
+
+  meta = with stdenv.lib; {
+    platforms   = platforms.all;
+  };
+}
diff --git a/pkgs/development/tools/go-packr/deps.nix b/pkgs/development/tools/go-packr/deps.nix
new file mode 100644
index 000000000000..eccc88217e7b
--- /dev/null
+++ b/pkgs/development/tools/go-packr/deps.nix
@@ -0,0 +1,52 @@
+# This file was generated by https://github.com/kamilchm/go2nix v1.2.1
+[
+  {
+    goPackagePath = "github.com/pkg/errors";
+    fetch = {
+      type = "git";
+      url = "https://github.com/pkg/errors";
+      rev = "2233dee583dcf88f3c8b22cb7a33f05a499800d8";
+      sha256 = "0zicc8symqk43p7d8lk5cmg69rc3g9wr1vniw77yrbyn50yvp7bq";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/spf13/cobra";
+    fetch = {
+      type = "git";
+      url = "https://github.com/spf13/cobra";
+      rev = "v0.0.3";
+      sha256 = "1q1nsx05svyv9fv3fy6xv6gs9ffimkyzsfm49flvl3wnvf1ncrkd";
+    };
+  }
+
+  {
+    goPackagePath = "github.com/spf13/pflag";
+    fetch = {
+      type = "git";
+      url = "https://github.com/spf13/pflag";
+      rev = "v1.0.3";
+      sha256 = "1cj3cjm7d3zk0mf1xdybh0jywkbbw7a6yr3y22x9sis31scprswd";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/sync";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/sync";
+      rev = "1d60e4601c6fd243af51cc01ddf169918a5407ca";
+      sha256 = "046jlanz2lkxq1r57x9bl6s4cvfqaic6p2xybsj8mq1120jv4rs6";
+    };
+  }
+
+  {
+    goPackagePath = "golang.org/x/net";
+    fetch = {
+      type = "git";
+      url = "https://go.googlesource.com/net";
+      rev = "146acd28ed5894421fb5aac80ca93bc1b1f46f87";
+      sha256 = "0d177474z85nvxz8ch6y9wjqz288844wwx8q9za3x2njnk4jbgxj";
+    };
+  }
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 41383f055567..717147d21f71 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -118,6 +118,10 @@ with pkgs;
 
   corgi = callPackage ../development/tools/corgi { };
 
+  concourse = callPackage ../development/tools/continuous-integration/concourse { };
+
+  garden-runc = callPackage ../development/tools/continuous-integration/concourse/garden-runc { };
+
   dhallToNix = callPackage ../build-support/dhall-to-nix.nix {
     inherit dhall-nix;
   };
@@ -14658,8 +14662,9 @@ with pkgs;
 
   go-bindata-assetfs = callPackage ../development/tools/go-bindata-assetfs { };
 
-  go-protobuf = callPackage ../development/tools/go-protobuf { };
+  go-packr = callPackage ../development/tools/go-packr { };
 
+  go-protobuf = callPackage ../development/tools/go-protobuf { };
 
   go-symbols = callPackage ../development/tools/go-symbols { };
 
