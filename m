From: "Robin Rittsteiger" <robinrittsteiger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/versitygw: init module
Date: Thu, 26 Nov 2026 21:53:56 +0000
Message-ID: <593874.patch.1348c3e10e19@nixpkgs.nixlore.dev>
In-Reply-To: <593874@nixpkgs.nixlore.dev>
References: <593874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593874/commits/1348c3e10e192a16fee0de7301d973b3d5693a93
X-GitHub-Login: rrittste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi 1.5.2 (openai-codex/gpt-6-luna)
Assisted-by: Pi 1.5.2 (openai-codex/gpt-6.1-sol)
Assisted-by: Pi 1.5.2 (openai-codex/gpt-6.1-terra)
---
 nixos/doc/manual/redirects.json               |   6 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/web-servers/versitygw.md |  80 ++++++
 .../services/web-servers/versitygw.nix        | 192 +++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/versitygw.nix                     | 263 ++++++++++++++++++
 pkgs/by-name/ve/versitygw/package.nix         |   7 +
 8 files changed, 552 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/versitygw.md
 create mode 100644 nixos/modules/services/web-servers/versitygw.nix
 create mode 100644 nixos/tests/versitygw.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 6c780b2b8a4d..de764b86fa52 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1542,6 +1542,12 @@
   "modules-services-certspotter-hooks": [
     "index.html#modules-services-certspotter-hooks"
   ],
+  "module-services-versitygw": [
+    "index.html#module-services-versitygw"
+  ],
+  "module-services-versitygw-external-storage": [
+    "index.html#module-services-versitygw-external-storage"
+  ],
   "module-services-wanderer": [
     "index.html#module-services-wanderer"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 42ffe6d026bf..4cd7e1911e03 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -18,6 +18,8 @@
 
 - [Edgepad](https://github.com/assembledev/edgepad), a touchpad edge gesture daemon. Available as [services.edgepad](#opt-services.edgepad.enable).
 
+- [services.versitygw](#opt-services.versitygw.enable), a filesystem-backed S3-compatible gateway.
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [Musivault](https://github.com/Jeanball/Musivault), a web application to catalog and explore your vinyl and CD collection. Available as [services.musivault](#opt-services.musivault.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 54b7958a3f45..a1a136daa5ee 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1962,6 +1962,7 @@
   ./services/web-servers/ttyd.nix
   ./services/web-servers/tusd.nix
   ./services/web-servers/uwsgi.nix
+  ./services/web-servers/versitygw.nix
   ./services/web-servers/vinyl-cache/default.nix
   ./services/x11/clight.nix
   ./services/x11/colord.nix
diff --git a/nixos/modules/services/web-servers/versitygw.md b/nixos/modules/services/web-servers/versitygw.md
new file mode 100644
index 000000000000..7eca21202845
--- /dev/null
+++ b/nixos/modules/services/web-servers/versitygw.md
@@ -0,0 +1,80 @@
+# Versity S3 Gateway {#module-services-versitygw}
+
+[Versity S3 Gateway](https://github.com/versity/versitygw) exposes a filesystem through an S3-compatible API.
+Its default POSIX metadata backend requires extended attributes.
+
+```nix
+{
+  services.versitygw = {
+    enable = true;
+    rootDirectory = "/srv/versitygw";
+    environmentFile = "/run/secrets/versitygw.env";
+    settings = {
+      VGW_PORT = "127.0.0.1:7070";
+      VGW_ADMIN_PORT = "127.0.0.1:7080";
+    };
+  };
+}
+```
+
+Provision [](#opt-services.versitygw.environmentFile) at runtime with `ROOT_ACCESS_KEY` and `ROOT_SECRET_KEY`, and restrict access to the file.
+Keep secrets out of [](#opt-services.versitygw.settings), Nix path literals and `pkgs.writeText`: they enter the world-readable Nix store.
+Configure other environment variables through `settings`; see the [upstream configuration reference](https://github.com/versity/versitygw/wiki/Global-Options).
+
+The example binds S3 and the admin API to separate loopback ports; use `http://127.0.0.1:7080` for administration.
+The module does not open firewall ports.
+Without `VGW_PORT`, upstream listens on all interfaces on port 7070; without `VGW_ADMIN_PORT`, the admin API shares the S3 listener.
+Expose only the S3 listener through TLS or a reverse proxy, and keep the admin endpoint restricted.
+A separate admin listener serves HTTP unless both `VGW_ADMIN_CERT` and `VGW_ADMIN_CERT_KEY` are set, independently of S3 TLS.
+Keep private keys out of the Nix store and readable by the service user.
+
+The module creates a missing [](#opt-services.versitygw.rootDirectory) with mode `0750`, owned by the configured service user and group.
+It preserves an existing object root's ownership and permissions.
+Grant the service user access through ownership, group membership or ACLs, including parent-directory traversal and read/write access to objects and metadata.
+To explicitly enforce ownership and mode on the root, add a non-recursive tmpfiles `z` rule:
+
+```nix
+{
+  systemd.tmpfiles.rules = [
+    "z /srv/versitygw 0750 versitygw versitygw - -"
+  ];
+}
+```
+
+Adjust the path, user and group to match the service configuration.
+The rule enforces these settings on each tmpfiles run, without changing files or subdirectories below the root.
+
+The module keeps IAM state in `/var/lib/versitygw/iam`.
+Optional [](#opt-services.versitygw.usersFile) replaces the account store on every service start, discarding runtime account changes.
+Keep its source restricted to root; see the [upstream internal IAM backend](https://github.com/versity/versitygw/wiki/Global-Options#internal-file-backend) for account administration.
+Manage buckets and policies through the upstream administration CLI or an S3 client; the module does not reconcile them.
+
+Back up the object root, IAM state and any external metadata/version directories together.
+With the default metadata backend, preserve extended attributes when backing up and restoring: copying file contents alone loses S3 metadata.
+
+## External metadata and version storage {#module-services-versitygw-external-storage}
+
+The POSIX backend supports `VGW_META_SIDECAR` for metadata and `VGW_VERSIONING_DIR` for non-current object versions.
+Create these directories outside the object root and grant the service user write access.
+The service uses `ProtectSystem=strict`, so also allow the directories through `ReadWritePaths`:
+
+```nix
+{
+  services.versitygw.settings = {
+    VGW_META_SIDECAR = "/srv/s3-metadata";
+    VGW_VERSIONING_DIR = "/srv/s3-versions";
+  };
+  systemd.tmpfiles.rules = [
+    "d /srv/s3-metadata 0750 versitygw versitygw -"
+    "d /srv/s3-versions 0750 versitygw versitygw -"
+  ];
+  systemd.services.versitygw.serviceConfig.ReadWritePaths = [
+    "/srv/s3-metadata"
+    "/srv/s3-versions"
+  ];
+}
+```
+
+The example uses the default service user and group.
+Use absolute paths and avoid sidecar paths sharing the object root's string prefix, which upstream rejects.
+Setting `VGW_VERSIONING_DIR` enables versioning support; enable versioning for each bucket through the S3 API.
diff --git a/nixos/modules/services/web-servers/versitygw.nix b/nixos/modules/services/web-servers/versitygw.nix
new file mode 100644
index 000000000000..343d949a0149
--- /dev/null
+++ b/nixos/modules/services/web-servers/versitygw.nix
@@ -0,0 +1,192 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.versitygw;
+  stateDirectory = "/var/lib/versitygw";
+  iamDirectory = "${stateDirectory}/iam";
+  seedUsers = pkgs.writeShellScript "versitygw-seed-users" ''
+    set -eu
+    ${pkgs.coreutils}/bin/install -d -m 0700 ${lib.escapeShellArg iamDirectory}
+    ${lib.optionalString (cfg.usersFile != null) ''
+      ${pkgs.coreutils}/bin/install -m 0600 \
+        "$CREDENTIALS_DIRECTORY/users.json" ${lib.escapeShellArg "${iamDirectory}/users.json"}
+    ''}
+  '';
+in
+{
+  meta = {
+    doc = ./versitygw.md;
+    maintainers = [ lib.maintainers.rrittste ];
+  };
+
+  options.services.versitygw = {
+    enable = lib.mkEnableOption "the Versity S3 Gateway";
+    package = lib.mkPackageOption pkgs "versitygw" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "versitygw";
+      example = "s3-gateway";
+      description = "User account under which the gateway runs. A non-default account must already exist.";
+    };
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "versitygw";
+      example = "s3-gateway";
+      description = "Group under which the gateway runs. A non-default group must already exist.";
+    };
+    backend = lib.mkOption {
+      type = lib.types.enum [
+        "posix"
+        "scoutfs"
+      ];
+      default = "posix";
+      example = "scoutfs";
+      description = "Filesystem backend. The filesystem must support extended attributes.";
+    };
+    rootDirectory = lib.mkOption {
+      type = lib.types.path;
+      example = "/srv/versitygw";
+      description = ''
+        Directory served by the gateway. Each subdirectory is a bucket and
+        objects are stored as files. A missing directory is created with mode
+        0750 and owned by the service user and group. Existing ownership and
+        permissions are left unchanged. Grant the service user the required
+        access to an existing directory and its contents.
+      '';
+    };
+    environmentFile = lib.mkOption {
+      type = lib.types.path;
+      example = "/run/secrets/versitygw.env";
+      description = ''
+        Runtime environment file containing ROOT_ACCESS_KEY and ROOT_SECRET_KEY.
+        Use an absolute path as a string, not a Nix path literal, to keep the
+        credentials out of the Nix store. Values override those in settings.
+      '';
+    };
+    usersFile = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = "/run/secrets/versitygw-users.json";
+      description = ''
+        Runtime JSON IAM account store, copied to /var/lib/versitygw/iam/users.json
+        with mode 0600 before every start. The source may be owned by root.
+        It is loaded as a systemd credential, subject to systemd's total
+        credential size limit (currently 1 MB per service).
+        Use an absolute path as a string to keep account secrets out of the
+        Nix store. When set, accounts created through the admin API are
+        discarded on restart; otherwise the gateway manages its own IAM store.
+      '';
+    };
+    settings = lib.mkOption {
+      type =
+        with lib.types;
+        attrsOf (
+          nullOr (oneOf [
+            str
+            int
+            bool
+          ])
+        );
+      default = { };
+      example = {
+        VGW_PORT = "127.0.0.1:7070";
+        VGW_ADMIN_PORT = "127.0.0.1:7080";
+        VGW_REGION = "us-east-1";
+      };
+      description = ''
+        Environment variables documented by versitygw --help. Booleans are
+        rendered as true or false; null values are omitted. Never put secrets
+        here: they become world-readable in the Nix store. Use environmentFile
+        instead. VGW_IAM_DIR is managed by this module.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = !(cfg.settings ? VGW_IAM_DIR);
+        message = "services.versitygw.settings must not set VGW_IAM_DIR; the module manages the IAM directory.";
+      }
+      {
+        assertion =
+          !lib.any (key: builtins.hasAttr key cfg.settings) [
+            "ROOT_ACCESS_KEY"
+            "ROOT_ACCESS_KEY_ID"
+            "ROOT_SECRET_KEY"
+            "ROOT_SECRET_ACCESS_KEY"
+          ];
+        message = "services.versitygw.settings must not contain root credentials; use environmentFile instead.";
+      }
+    ];
+
+    users.users = lib.mkIf (cfg.user == "versitygw") {
+      versitygw = {
+        isSystemUser = true;
+        inherit (cfg) group;
+        home = stateDirectory;
+      };
+    };
+    users.groups = lib.mkIf (cfg.group == "versitygw") { versitygw = { }; };
+
+    systemd.tmpfiles.rules = [
+      "d ${
+        builtins.toJSON (lib.replaceStrings [ "%" ] [ "%%" ] cfg.rootDirectory)
+      } :0750 :${cfg.user} :${cfg.group} - -"
+    ];
+
+    systemd.services.versitygw = {
+      description = "Versity S3 Gateway";
+      documentation = [ "https://github.com/versity/versitygw" ];
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      environment = lib.mapAttrs (
+        _: value: if lib.isBool value then lib.boolToString value else toString value
+      ) (lib.filterAttrs (_: value: value != null) cfg.settings);
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = "versitygw";
+        StateDirectoryMode = "0700";
+        EnvironmentFile = cfg.environmentFile;
+        LoadCredential = lib.optional (cfg.usersFile != null) "users.json:${toString cfg.usersFile}";
+        ExecStartPre = seedUsers;
+        ExecStart = utils.escapeSystemdExecArgs [
+          (lib.getExe cfg.package)
+          "--iam-dir"
+          iamDirectory
+          cfg.backend
+          cfg.rootDirectory
+        ];
+        Restart = "on-failure";
+        RestartSec = 5;
+        UMask = "0077";
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ProtectKernelTunables = true;
+        ProtectKernelModules = true;
+        ProtectControlGroups = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+        ];
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        ReadWritePaths = [ (builtins.toJSON (lib.replaceStrings [ "%" ] [ "%%" ] cfg.rootDirectory)) ];
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7b9f02e3bd4d..9ceca6272ade 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2028,6 +2028,7 @@ in
   velocity = runTest ./velocity.nix;
   vengi-tools = runTest ./vengi-tools.nix;
   veroroute = runTest ./veroroute.nix;
+  versitygw = runTest ./versitygw.nix;
   victorialogs = import ./victorialogs { inherit runTest; };
   victoriametrics = import ./victoriametrics { inherit runTest; };
   victoriatraces = import ./victoriatraces { inherit runTest; };
diff --git a/nixos/tests/versitygw.nix b/nixos/tests/versitygw.nix
new file mode 100644
index 000000000000..5ece3c3709d1
--- /dev/null
+++ b/nixos/tests/versitygw.nix
@@ -0,0 +1,263 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  # Public fixtures only; production credentials must never enter the store.
+  rootEnvironment = pkgs.writeText "versitygw-test.env" ''
+    ROOT_ACCESS_KEY=fixture-root
+    ROOT_SECRET_KEY=fixture-root-secret
+  '';
+  users = pkgs.writeText "versitygw-test-users.json" (
+    builtins.toJSON {
+      accessAccounts.fixture-reader = {
+        access = "fixture-reader";
+        secret = "fixture-reader-secret";
+        role = "user";
+        userID = 1001;
+        groupID = 1001;
+        projectID = 0;
+      };
+    }
+  );
+  policy = pkgs.writeText "versitygw-test-policy.json" (
+    builtins.toJSON {
+      Version = "2012-10-17";
+      Statement = [
+        {
+          Effect = "Allow";
+          Principal.AWS = [ "fixture-reader" ];
+          Action = [ "s3:GetObject" ];
+          Resource = [ "arn:aws:s3:::test-bucket/*" ];
+        }
+      ];
+    }
+  );
+  aws = "aws --endpoint-url http://127.0.0.1:7070";
+  reader = "AWS_ACCESS_KEY_ID=fixture-reader AWS_SECRET_ACCESS_KEY=fixture-reader-secret ${aws}";
+  disabled = (pkgs.nixos { system.stateVersion = lib.trivial.release; }).config;
+in
+{
+  name = "versitygw";
+
+  assertions = [
+    {
+      assertion = !(disabled.systemd.services ? versitygw) && !(disabled.users.users ? versitygw);
+      message = "Disabling VersityGW must not require credentials or create a service or user.";
+    }
+    {
+      assertion = config.nodes.machine.networking.firewall.allowedTCPPorts == [ ];
+      message = "VersityGW must not open firewall ports automatically.";
+    }
+  ]
+  ++
+    map
+      (key: {
+        assertion =
+          lib.length (
+            lib.filter (a: !a.assertion && lib.hasPrefix "services.versitygw." a.message)
+              (pkgs.nixos {
+                system.stateVersion = lib.trivial.release;
+                services.versitygw = {
+                  enable = true;
+                  rootDirectory = "/srv/versitygw";
+                  environmentFile = "/run/secrets/versitygw.env";
+                  settings.${key} = "fixture";
+                };
+              }).config.assertions
+          ) == 1;
+        message = "VersityGW must reject ${key} in settings.";
+      })
+      [
+        "VGW_IAM_DIR"
+        "ROOT_ACCESS_KEY"
+        "ROOT_ACCESS_KEY_ID"
+        "ROOT_SECRET_KEY"
+        "ROOT_SECRET_ACCESS_KEY"
+      ];
+
+  defaults = {
+    environment.systemPackages = [ pkgs.awscli2 ];
+    environment.variables = {
+      AWS_ACCESS_KEY_ID = "fixture-root";
+      AWS_SECRET_ACCESS_KEY = "fixture-root-secret";
+      AWS_DEFAULT_REGION = "us-east-1";
+      AWS_EC2_METADATA_DISABLED = "true";
+      AWS_PAGER = "";
+    };
+  };
+
+  nodes.machine = {
+    virtualisation.memorySize = 1024;
+    services.versitygw = {
+      enable = true;
+      rootDirectory = "/srv/versitygw data";
+      environmentFile = "/run/versitygw-test/root.env";
+      usersFile = "/run/versitygw-test/users.json";
+      settings = {
+        VGW_PORT = "127.0.0.1:7070";
+        VGW_ADMIN_PORT = "127.0.0.1:7080";
+        VGW_QUIET = true;
+        VGW_MAX_REQUESTS = 100;
+        VGW_UNUSED = null;
+      };
+    };
+    systemd.tmpfiles.rules = [
+      "d /run/versitygw-test 0700 root root -"
+      "C /run/versitygw-test/root.env 0600 root root - ${rootEnvironment}"
+      "C /run/versitygw-test/users.json 0600 root root - ${users}"
+    ];
+  };
+
+  nodes.unseeded = {
+    virtualisation.memorySize = 1024;
+    users.groups.object-storage = { };
+    users.users.versitygw.extraGroups = [ "object-storage" ];
+    services.versitygw = {
+      enable = true;
+      rootDirectory = "/srv/s3-%m's data";
+      environmentFile = "/run/versitygw-test/root.env";
+      settings = {
+        VGW_PORT = "127.0.0.1:7070";
+        VGW_META_SIDECAR = "/srv/s3-metadata";
+        VGW_VERSIONING_DIR = "/srv/s3-versions";
+      };
+    };
+    systemd.tmpfiles.rules = [
+      "d /run/versitygw-test 0700 root root -"
+      "C /run/versitygw-test/root.env 0600 root root - ${rootEnvironment}"
+      "d /srv/s3-metadata 0750 versitygw versitygw -"
+      "d /srv/s3-versions 0750 versitygw versitygw -"
+    ];
+    systemd.services.versitygw.serviceConfig.ReadWritePaths = [
+      "/srv/s3-metadata"
+      "/srv/s3-versions"
+    ];
+  };
+
+  testScript =
+    { nodes }:
+    let
+      admin = "${lib.getExe nodes.machine.services.versitygw.package} admin --access fixture-root --secret fixture-root-secret";
+      takeoverRule = pkgs.writeText "versitygw-takeover.conf" ''
+        z ${
+          builtins.toJSON (
+            lib.replaceStrings [ "%" ] [ "%%" ] nodes.unseeded.services.versitygw.rootDirectory
+          )
+        } 0750 versitygw versitygw - -
+      '';
+    in
+    ''
+      import shlex
+
+      object_root = shlex.quote(${builtins.toJSON nodes.unseeded.services.versitygw.rootDirectory})
+      start_all()
+      unseeded.wait_for_unit("versitygw.service")
+      unseeded.wait_for_open_port(7070, timeout=60)
+      unseeded.succeed("test -d /var/lib/versitygw/iam")
+      machine.wait_for_unit("versitygw.service")
+      machine.wait_for_open_port(7070)
+
+      with subtest("new object roots and private state have restrictive permissions"):
+          assert machine.succeed("stat -c '%U:%G:%a' '/srv/versitygw data'").strip() == "versitygw:versitygw:750"
+          assert unseeded.succeed(f"stat -c '%U:%G:%a' {object_root}").strip() == "versitygw:versitygw:750"
+          assert machine.succeed("stat -c '%U:%G:%a' /var/lib/versitygw").strip() == "versitygw:versitygw:700"
+
+      with subtest("existing object roots retain administrator-managed permissions"):
+          unseeded.succeed(
+              "systemctl stop versitygw.service",
+              f"chown root:object-storage {object_root}",
+              f"chmod 2770 {object_root}",
+              f"printf sentinel > {object_root}/sentinel",
+              f"chmod 0660 {object_root}/sentinel",
+              "systemd-tmpfiles --create /etc/tmpfiles.d/00-nixos.conf",
+          )
+          attributes = unseeded.succeed(f"stat -c '%U:%G:%a' {object_root}").strip()
+          assert attributes == "root:object-storage:2770", attributes
+          assert unseeded.succeed(f"stat -c '%U:%G:%a' {object_root}/sentinel").strip() == "root:object-storage:660"
+          unseeded.succeed("systemctl start versitygw.service")
+          unseeded.wait_for_unit("versitygw.service")
+          unseeded.wait_for_open_port(7070)
+
+      with subtest("environment values are rendered without null entries"):
+          environment = machine.succeed("systemctl show versitygw.service -p Environment --value").split()
+          assert "VGW_QUIET=true" in environment
+          assert "VGW_MAX_REQUESTS=100" in environment
+          assert not any(value.startswith("VGW_UNUSED=") for value in environment)
+
+      with subtest("admin API is confined to its separate loopback listener"):
+          machine.fail("${admin} --endpoint-url http://127.0.0.1:7070 list-users")
+          machine.wait_for_open_port(7080, timeout=60)
+          assert "fixture-reader" in machine.succeed("${admin} --endpoint-url http://127.0.0.1:7080 list-users")
+          listeners = machine.succeed("ss -ltnH 'sport = :7080'").splitlines()
+          assert [line.split()[3] for line in listeners] == ["127.0.0.1:7080"]
+
+      with subtest("external sidecar metadata and version storage"):
+          unseeded.succeed("${aws} s3api create-bucket --bucket test-bucket")
+          unseeded.succeed("${aws} s3api put-bucket-versioning --bucket test-bucket --versioning-configuration Status=Enabled")
+          unseeded.succeed("printf first > /tmp/first; printf second > /tmp/second")
+          first = unseeded.succeed("${aws} s3api put-object --bucket test-bucket --key versioned --body /tmp/first --metadata revision=first --query VersionId --output text").strip()
+          second = unseeded.succeed("${aws} s3api put-object --bucket test-bucket --key versioned --body /tmp/second --metadata revision=second --query VersionId --output text").strip()
+          assert first != second
+          for version, body in [(first, "first"), (second, "second")]:
+              revision = unseeded.succeed(f"${aws} s3api get-object --bucket test-bucket --key versioned --version-id {version} --query Metadata.revision --output text /tmp/retrieved").strip()
+              assert revision == body
+              assert unseeded.succeed("cat /tmp/retrieved") == body
+          unseeded.succeed("test -n \"$(find /srv/s3-metadata -type f -print -quit)\"")
+          unseeded.succeed("test -n \"$(find /srv/s3-versions -type f -print -quit)\"")
+
+      with subtest("explicit takeover changes only the object root"):
+          unseeded.succeed(
+              "systemctl stop versitygw.service",
+              "systemd-tmpfiles --create /etc/tmpfiles.d/00-nixos.conf ${takeoverRule}",
+          )
+          assert unseeded.succeed(f"stat -c '%U:%G:%a' {object_root}").strip() == "versitygw:versitygw:750"
+          assert unseeded.succeed(f"stat -c '%U:%G:%a' {object_root}/sentinel").strip() == "root:object-storage:660"
+          assert unseeded.succeed(f"cat {object_root}/sentinel") == "sentinel"
+
+      with subtest("runtime credentials, IAM seeding and S3 access"):
+          machine.fail("runuser -u versitygw -- test -r /run/versitygw-test/users.json")
+          assert machine.succeed("stat -c '%U:%G:%a' /var/lib/versitygw/iam/users.json").strip() == "versitygw:versitygw:600"
+          machine.succeed(
+              "${aws} s3api create-bucket --bucket test-bucket",
+              "printf 'hello, S3' > /tmp/hello",
+              "${aws} s3 cp /tmp/hello s3://test-bucket/hello",
+              "${aws} s3api put-bucket-policy --bucket test-bucket --policy file://${policy}",
+          )
+          assert "test-bucket" in machine.succeed("${aws} s3api list-buckets --query 'Buckets[].Name' --output text").split()
+          machine.succeed(
+              "${reader} s3 cp s3://test-bucket/hello /tmp/retrieved",
+              "cmp /tmp/hello /tmp/retrieved",
+          )
+          assert "AccessDenied" in machine.fail("${reader} s3 cp /tmp/hello s3://test-bucket/forbidden 2>&1")
+          machine.succeed("test -f '/srv/versitygw data/test-bucket/hello'")
+
+      with subtest("restart preserves objects and restores the declared account set"):
+          machine.succeed("printf '%s' '{\"accessAccounts\":{}}' > /var/lib/versitygw/iam/users.json")
+          machine.succeed("systemctl restart versitygw.service")
+          machine.wait_for_unit("versitygw.service")
+          machine.wait_for_open_port(7070)
+          assert "test-bucket" in machine.succeed("${aws} s3api list-buckets --query 'Buckets[].Name' --output text").split()
+          machine.succeed(
+              "${reader} s3 cp s3://test-bucket/hello /tmp/retrieved",
+              "cmp /tmp/hello /tmp/retrieved",
+          )
+          assert "AccessDenied" in machine.fail("${reader} s3 cp /tmp/hello s3://test-bucket/forbidden 2>&1")
+
+      with subtest("IAM symlink cannot modify a root-owned directory"):
+          machine.succeed("systemctl stop versitygw.service")
+          machine.succeed("mkdir -m 0755 /root/iam-target; echo sentinel > /root/iam-target/users.json")
+          machine.succeed("mv /var/lib/versitygw/iam /var/lib/versitygw/iam-backup")
+          machine.succeed("runuser -u versitygw -- ln -s /root/iam-target /var/lib/versitygw/iam")
+          status, _ = machine.execute("systemctl start versitygw.service")
+          assert status != 0
+          assert machine.succeed("stat -c '%U:%G:%a' /root/iam-target").strip() == "root:root:755"
+          assert machine.succeed("cat /root/iam-target/users.json").strip() == "sentinel"
+
+      machine.shutdown()
+      unseeded.shutdown()
+    '';
+}
diff --git a/pkgs/by-name/ve/versitygw/package.nix b/pkgs/by-name/ve/versitygw/package.nix
index b535bac95369..e6c9580488c3 100644
--- a/pkgs/by-name/ve/versitygw/package.nix
+++ b/pkgs/by-name/ve/versitygw/package.nix
@@ -3,6 +3,8 @@
   fetchFromGitHub,
   buildGoModule,
   nix-update-script,
+  nixosTests,
+  stdenv,
   versionCheckHook,
 }:
 
@@ -47,6 +49,11 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "--version";
 
   passthru = {
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      nixos = nixosTests.versitygw.extendNixOS {
+        module.services.versitygw.package = finalAttrs.finalPackage;
+      };
+    };
     updateScript = nix-update-script { };
   };
 
