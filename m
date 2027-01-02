From: "eveeifyeve" <open-source@eveeifyeve.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modular-services: add user creation/spec support
Date: Sat, 02 Jan 2027 07:49:09 +0000
Message-ID: <610475.patch.31b9ed01f306@nixpkgs.nixlore.dev>
In-Reply-To: <610475@nixpkgs.nixlore.dev>
References: <610475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610475/commits/31b9ed01f30676c185fcbcf6c6df63ed188fd396
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: (omp) opencode/glm-5.3-flash
Assisted-by: (omp) opencode/muse-spark-1.3-contributor
Assisted-by: (omp) opencode/deepseek-v4.1-flash-1214
---
 doc/build-helpers/testers.chapter.md          |  14 +-
 lib/services/identity.nix                     | 137 +++++
 lib/services/service.nix                      |   1 +
 lib/services/test.nix                         |  27 +
 .../manual/development/modular-services.md    |  78 +++
 nixos/doc/manual/redirects.json               |   3 +
 nixos/modules/system/service/README.md        |   2 +-
 .../system/service/systemd/identity.nix       | 239 ++++++++
 .../system/service/systemd/service.nix        |   7 +
 .../modules/system/service/systemd/system.nix |  84 +++
 nixos/modules/system/service/systemd/test.nix | 528 ++++++++++++++++++
 nixos/tests/system-services-compliance.nix    |   6 +
 .../testers/modular-service-compliance.nix    | 260 ++++++++-
 13 files changed, 1381 insertions(+), 5 deletions(-)
 create mode 100644 lib/services/identity.nix
 create mode 100644 nixos/modules/system/service/systemd/identity.nix

diff --git a/doc/build-helpers/testers.chapter.md b/doc/build-helpers/testers.chapter.md
index 313004b0b454..0bf3c0db0be2 100644
--- a/doc/build-helpers/testers.chapter.md
+++ b/doc/build-helpers/testers.chapter.md
@@ -758,7 +758,11 @@ Notable attributes:
 
 Compliance suite for [modular service](https://nixos.org/manual/nixos/unstable/#modular-services) integrations.
 
-Tests that a service manager integration correctly handles the portable modular services contract: `process.argv`, sub-services, assertions, and warnings.
+Tests that a service manager integration correctly handles the portable modular services contract: `process.argv`, sub-services, assertions, warnings, and identity (user/group requests).
+
+The identity coverage is probed: services that make no identity requests must resolve to a non-null username on platforms that support users, and to `null` everywhere on platforms without user support.
+
+When user support is present, the suite checks the default resolution, the pass-through of requests, `identity.sameUser` references, and the precedence of requests set on the referencing service, and it runs a service that records the user and group it actually runs as.
 
 ### Return value {#tester-modularServiceCompliance-return}
 
@@ -787,8 +791,8 @@ An attribute set of derivations which perform the tests during their build.
 
 `sharedDir` (string)
 
-: Path to a directory writable by service processes and readable by `testExe`.
-  The integration must ensure this directory is available when the services and `testExe` run.
+: Path to a directory writable used by the specification tests which is readable by `testExe`.
+  The integration must ensure this directory is available when the specification tests and `testExe` run.
 
 `callReload` (function)
 
@@ -862,4 +866,8 @@ The following compliance items are not yet automated and must be verified manual
   A service with `warnings = [ "..." ]` must surface the warning to the user.
   On NixOS these are `builtins.warn` messages emitted during evaluation.
 
+- **sharedDir is writable by every specification test.**
+  Tests may run as distinct users for the per-service identity which is the default on platforms that support users, while each of them writes to its own subdirectory of `sharedDir`.
+  The integration must ensure `sharedDir` is available and writable by all of them.
+
 [file system object]: https://nix.dev/manual/nix/latest/store/file-system-object
diff --git a/lib/services/identity.nix b/lib/services/identity.nix
new file mode 100644
index 000000000000..0b9f6b57f387
--- /dev/null
+++ b/lib/services/identity.nix
@@ -0,0 +1,137 @@
+# User/group identity for modular services.
+# See https://github.com/NixOS/nixpkgs/issues/545287
+#
+# This module declares the portable *request* options. The values set here are
+# requests: the service manager resolves them to the real values by re-declaring
+# these options with `apply` functions, so that reading the option values yields
+# the identity that the service will actually run as, or `null` on platforms
+# that do not support users.
+#
+# A service module may set these options portably; on a service manager that
+# does not use them, the values remain as they were set.
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+  # Sourced from ./types.nix rather than taken as a module argument, so that
+  # `modularServiceReference` stays inside lib/services and no service
+  # framework has to provide it.
+  inherit (import ./types.nix { inherit lib; }) modularServiceReference;
+in
+{
+  options.identity = mkOption {
+    description = ''
+      User and group identity for this service.
+
+      The option values in this option tree are *requests*. The service manager
+      implementation resolves them to the real values, so that reading the
+      values yields the identity that the service will actually run as, or
+      `null` on platforms that do not support users.
+
+      Services make no identity requests by default. How a service manager
+      resolves requests, and what a service that makes no request runs as, is
+      implementation-specific. On platforms that support users, a service that
+      makes an identity request typically runs as its own user whose name is
+      derived from the service's attribute path, with uid/gid allocated by the
+      platform, unless overridden.
+    '';
+    type = types.submodule {
+      options = {
+        user = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = ''
+            The user account to run this service as.
+
+            If `null`, the service manager may derive a user name from the
+            service's attribute path when the service makes an identity
+            request, unless {option}`identity.sameUser` is set. The resolved
+            user for a service that makes no identity request is
+            implementation-specific.
+          '';
+        };
+
+        uid = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = ''
+            The numeric uid for the service user.
+
+            If `null`, the uid is allocated by the platform; e.g. NixOS picks
+            a free uid on activation.
+          '';
+        };
+
+        group = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = ''
+            The primary group to run this service as.
+
+            If `null`, the service manager derives it from the user, typically
+            as a user-private group named after the user, unless
+            {option}`identity.sameUser` is set.
+          '';
+        };
+
+        gid = mkOption {
+          type = types.nullOr types.int;
+          default = null;
+          description = ''
+            The numeric gid for the service's primary group.
+
+            If `null`, the gid is allocated by the platform; e.g. NixOS picks
+            a free gid on activation.
+          '';
+        };
+
+        groups = mkOption {
+          type = types.nullOr (types.listOf types.str);
+          default = null;
+          description = ''
+            Supplementary groups for the service user.
+
+            When {option}`identity.gids` is also set, the two lists are
+            paired positionally: the i-th gid is the gid of the i-th group.
+          '';
+        };
+
+        gids = mkOption {
+          type = types.nullOr (types.listOf types.int);
+          default = null;
+          description = ''
+            Numeric gids for the supplementary groups in
+            {option}`identity.groups`, paired positionally.
+
+            Must be empty or have the same length as
+            {option}`identity.groups`.
+          '';
+        };
+
+        sameUser = mkOption {
+          type = types.nullOr modularServiceReference;
+          default = null;
+          description = ''
+            Run this service as the same user and group as another modular
+            service: the referenced service's resolved identity (user, uid,
+            group, gid, groups, gids) is used for this service.
+
+            The value is the other service's configuration. Pass it with
+            `config`:
+
+            ```nix
+            services.bar = {
+              imports = [ ./bar.nix ];
+              identity.sameUser = config.services.foo;
+            };
+            ```
+
+            Options set on this service take precedence over the reference. The
+            referenced service's `sameUser` must not, transitively, reference this service,
+            because that would be infinite recursion.
+          '';
+        };
+      };
+    };
+    default = { };
+  };
+}
diff --git a/lib/services/service.nix b/lib/services/service.nix
index ef45e112dcf2..80b48c389a35 100644
--- a/lib/services/service.nix
+++ b/lib/services/service.nix
@@ -44,6 +44,7 @@ in
   imports = [
     ../modules/generic/meta-maintainers.nix
     ../modules/generic/assertions.nix
+    ./identity.nix
     (lib.modules.importApply ./config-data.nix { inherit pkgs; })
     ./sub-services.nix
   ];
diff --git a/lib/services/test.nix b/lib/services/test.nix
index f3bd3d30b6d7..828dee0e9c57 100644
--- a/lib/services/test.nix
+++ b/lib/services/test.nix
@@ -334,6 +334,33 @@ let
         };
       };
 
+    # Portable identity options: the values are requests. Without a service
+    # manager resolving them, unset values stay null and set values are kept.
+    assert
+      (lib.evalModules {
+        modules = [
+          {
+            options.myServices = mkOption {
+              type = types.attrsOf configured.serviceSubmodule;
+            };
+          }
+          {
+            myServices.my-service.identity = {
+              user = "app-account";
+              groups = [ "extra" ];
+            };
+          }
+        ];
+      }).config.myServices.my-service.identity == {
+        gid = null;
+        group = null;
+        gids = null;
+        groups = [ "extra" ];
+        sameUser = null;
+        uid = null;
+        user = "app-account";
+      };
+
     assert
       portable-lib.getWarnings [ "service1" ] exampleEval.config.services.service1 == [
         "in service1: The `foo' service is deprecated and will go away soon!"
diff --git a/nixos/doc/manual/development/modular-services.md b/nixos/doc/manual/development/modular-services.md
index a63dc9030e6e..92a172704f96 100644
--- a/nixos/doc/manual/development/modular-services.md
+++ b/nixos/doc/manual/development/modular-services.md
@@ -78,6 +78,84 @@ This can be achieved in two ways:
 
 These aren't mutually exclusive. In fact, it is a good practice when developing services to first write them as individual services, and then compose them into a higher-level composition. Each of these services is a valid modular service, including their composition.
 
+## Identity {#modular-service-identity}
+
+Modular services have `identity.*` options for running a service as a specific user or group.
+The option values are *requests*: on platforms that support users, the service manager resolves them to the real values (the user name, its uid, and groups) when the values are read; on platforms without user support, they resolve to `null`.
+
+On platforms that support users, a service that makes an identity request without setting `identity.user` gets its own user.
+The user's name is derived from the service's attribute path, and the uid/gid is allocated by the platform (e.g. NixOS picks a free uid at activation).
+The primary group defaults to a user-private group named after the user.
+On NixOS, a service that makes no identity request at all runs as `root`, preserving the traditional behavior of services; set any `identity.*` option (for example `identity.user = null`) to opt into a dedicated user.
+
+To run services under a shared user without pinning names or ids, set `identity.sameUser` on a service to another service's *configuration*, which serves as a reference to it:
+
+```nix
+{
+  system.services.my-app = { config, ... }: {
+    # imports = [ pkgs.example.api pkgs.example.web ];
+    services.web = {
+      # Run the web instance as the api sub-service's user.
+      identity.sameUser = config.services.api;
+    };
+    # services.api.settings = {
+    #
+    # };
+  };
+}
+```
+
+Because the reference is the target service's configuration itself, such code is reusable regardless of where the composite module is imported; no service attribute paths have to be spelled out:
+
+```nix
+# my-composite-service.nix
+{ config, ... }: {
+  services.foo = {
+    imports = [ ./foo.nix ];
+  };
+  services.bar = {
+    imports = [ ./bar.nix ];
+    identity.sameUser = config.services.foo;
+  };
+}
+```
+
+This works because the service manager injects a built-in, read-only `absoluteServicePath` option on every service, turning each service configuration into a referenceable handle.
+The referenced service's resolved identity is used for the referencing service.
+
+Alternatively, a composing service can anchor the shared user on one of its sub-services:
+
+```nix
+{
+  system.services.my-app = { config, ... }: {
+    # imports = [ ... ];
+
+    # Run my-app itself as the same user as its `worker` sub-service.
+    identity.sameUser = config.services.worker;
+    services.worker.settings = {
+      #...
+    };
+  };
+}
+```
+
+Names and ids can be pinned at any granularity:
+
+```nix
+{
+  system.services.my-app.identity = {
+    user = "my-app";
+    uid = 300;
+    group = "my-app";
+    gid = 300;
+    groups = [ "www-data" ];
+    gids = [ 33 ];
+  };
+}
+```
+
+Each option can be pinned independently, such as only `identity.uid` while the name is still derived from the attribute path.
+
 ## Migration {#modular-service-migration}
 
 Many services could be migrated to the modular service system, but even when the modular service system is mature, it is not necessary to migrate all services.
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 18e838bc3b12..c4a61fe04ffb 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -403,6 +403,9 @@
   "modular-service-composition": [
     "index.html#modular-service-composition"
   ],
+  "modular-service-identity": [
+    "index.html#modular-service-identity"
+  ],
   "modular-service-migration": [
     "index.html#modular-service-migration"
   ],
diff --git a/nixos/modules/system/service/README.md b/nixos/modules/system/service/README.md
index d2124cbb1ec6..debaffc8956b 100644
--- a/nixos/modules/system/service/README.md
+++ b/nixos/modules/system/service/README.md
@@ -52,7 +52,7 @@ Many services implement automatic reloading or reloading on e.g. `SIGUSR1`, but
   If we parameterize `/etc/system-services`, it will have to become an `importApply` style module nonetheless (function returning module).
 
 - **Simple attribute structure**: Unlike `environment.etc`, `configData` uses a simpler structure with just `enable`, `name`, `text`, `source`, and `path` attributes. Complex ownership options were omitted for simplicity and portability.
-  Per-service user creation is still TBD.
+  Per-service user creation is covered by the `identity.*` options;
 
 ## No `pkgs` module argument
 
diff --git a/nixos/modules/system/service/systemd/identity.nix b/nixos/modules/system/service/systemd/identity.nix
new file mode 100644
index 000000000000..0703efd046e2
--- /dev/null
+++ b/nixos/modules/system/service/systemd/identity.nix
@@ -0,0 +1,239 @@
+# Resolution of modular service identity (user/group) requests for NixOS.
+# See https://github.com/NixOS/nixpkgs/issues/545287
+#
+# Like ./config-data-path.nix, this module is applied at every level of the
+# service tree, so that the resolution can depend on the service's attribute
+# path. It relies on the `absoluteServicePath` option that the service
+# framework injects on every service, which turns each service configuration
+# into a referenceable handle (`identity.sameUser`); see the portable
+# identity options.
+#
+# The resolution is performed with `apply` on the option declarations (see the
+# option re-declarations below), so that reading `config.identity.*` yields the
+# real value, or `null` on platforms that do not support users. `apply` is used
+# instead of `mkForce` because forcing the same options that the resolution
+# reads from would be infinite recursion.
+#
+# Resolution rules (with `supported = true`):
+# - `user`: the requested user, else the referenced service's user, else `root`
+#   when the service makes no identity request, else a name derived from the
+#   service's attribute path (`svc-<path>`). A service makes an identity request
+#   by explicitly defining any option in the `identity` option tree, including
+#   `identity.user = null`.
+# - `uid`: the requested uid, else the referenced service's uid, else `null`,
+#   which makes NixOS pick a free uid on activation.
+# - `group`: the requested group, else the referenced service's group, else the
+#   user (user-private group).
+# - `gid`: the requested gid, else the referenced service's gid, else `null`.
+# - `groups`/`gids`: the requested lists, else the referenced service's, else
+#   empty lists.
+{ lib }:
+let
+  inherit (lib) mkOption types;
+in
+rec {
+  /**
+    Create the identity resolution module for one level of the service tree.
+
+    # Inputs
+
+    `supported`
+
+    : 1\. Whether the platform supports user accounts. When `false`, all
+    identity values resolve to `null`, regardless of the requests.
+
+    `path`
+
+    : 2\. The absolute service path of the containing service, as a list of
+    attribute names. `[]` for the top-level service, so that `path ++ [ name ]`
+    is the service's own absolute service path.
+
+    # Output
+
+    A module, to be loaded into a service's module set.
+  */
+  mkIdentityModule =
+    { supported, path }:
+    {
+      lib,
+      config,
+      name,
+      ...
+    }:
+    let
+      # A user/group name derived from the service's attribute path. Names are
+      # limited to 31 characters by the system user registry.
+      derivedUser =
+        let
+          ownPath = path ++ [ name ];
+          userName = "svc-" + lib.strings.concatStringsSep "-" ownPath;
+        in
+        if lib.stringLength userName >= 32 then
+          throw "The user name `${userName}', derived from the service path `${lib.concatStringsSep "." ownPath}', is too long. User names are limited to 31 characters; set `identity.user' for this service."
+        else
+          userName;
+
+      # The identity referenced via `identity.sameUser`, resolved from the
+      # referenced service. `null` when not set. A service configuration is its
+      # own handle: it carries the resolved identity values directly.
+      refIdentity =
+        # The reference affects only services that actually resolve identities.
+        if config.identity.sameUser == null || !supported then null else config.identity.sameUser.identity;
+
+      # Resolution of each request value. Every `apply` receives the requested
+      # value as its argument, which is how the request is read without
+      # recursing into the option being resolved.
+      resolve = {
+        user =
+          anyRequest: request:
+          if !supported then
+            null
+          else if request != null then
+            request
+          else if refIdentity != null then
+            refIdentity.user
+          else if anyRequest then
+            derivedUser
+          else
+            "root";
+
+        uid =
+          request:
+          if !supported then
+            null
+          else if request != null then
+            request
+          else if refIdentity != null then
+            refIdentity.uid
+          else
+            null;
+
+        group =
+          request:
+          if !supported then
+            null
+          else if request != null then
+            request
+          else if refIdentity != null then
+            refIdentity.group
+          else
+            config.identity.user;
+
+        gid =
+          request:
+          if !supported then
+            null
+          else if request != null then
+            request
+          else if refIdentity != null then
+            refIdentity.gid
+          else
+            null;
+
+        groups =
+          request:
+          if !supported then
+            null
+          else if request != null then
+            request
+          else if refIdentity != null then
+            refIdentity.groups
+          else
+            [ ];
+
+        gids =
+          request:
+          if !supported then
+            null
+          else if request != null then
+            request
+          else if refIdentity != null then
+            refIdentity.gids
+          else
+            [ ];
+      };
+    in
+    {
+      _class = "service";
+      options = {
+        # Re-declare the portable `identity` option, adding the resolution as
+        # `apply`. Only `apply` may be set here: type, default and description
+        # come from the portable declaration, and setting any of them again
+        # would make the declarations unmergeable.
+        # `types.submodule` rather than `submoduleWith`, to match the portable
+        # declaration's type, so that they merge.
+        identity = mkOption {
+          type = types.submodule [
+            (
+              { options, ... }:
+              let
+                optionDefaultPriority = (lib.mkOptionDefault null).priority;
+                anyRequest = lib.any (o: o.highestPrio < optionDefaultPriority) [
+                  options.user
+                  options.uid
+                  options.group
+                  options.gid
+                  options.groups
+                  options.gids
+                  options.sameUser
+                ];
+              in
+              {
+                options = {
+                  user = mkOption {
+                    apply = resolve.user anyRequest;
+                  };
+                  uid = mkOption {
+                    apply = resolve.uid;
+                  };
+                  group = mkOption {
+                    apply = resolve.group;
+                  };
+                  gid = mkOption {
+                    apply = resolve.gid;
+                  };
+                  groups = mkOption {
+                    apply = resolve.groups;
+                  };
+                  gids = mkOption {
+                    apply = resolve.gids;
+                  };
+                };
+              }
+            )
+          ];
+        };
+
+        services = mkOption {
+          type = types.attrsOf (
+            types.submoduleWith {
+              modules = [
+                # `config` is captured from this (the containing service's)
+                # evaluation; each sub-service appends its own `name`, so
+                # `path ++ [ name ]` is the sub-service's own path.
+                (mkIdentityModule {
+                  inherit supported;
+                  path = config.absoluteServicePath;
+                })
+              ];
+            }
+          );
+        };
+      };
+
+      config = {
+        assertions = [
+          {
+            assertion =
+              config.identity.gids == null
+              || config.identity.gids == [ ]
+              || (
+                config.identity.groups != null
+                && lib.length config.identity.groups == lib.length config.identity.gids
+              );
+            message = "identity.gids must be empty or have the same length as identity.groups, because they are paired positionally.";
+          }
+        ];
+      };
+    };
+}
diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
index 76814d419931..e2e86575e167 100644
--- a/nixos/modules/system/service/systemd/service.nix
+++ b/nixos/modules/system/service/systemd/service.nix
@@ -217,6 +217,13 @@ in
         ExecStart = [
           config.systemd.mainExecStart
         ];
+        # The resolved service identity; null on platforms without user
+        # support, in which case the directive is omitted.
+        User = lib.mkIf (config.identity.user != null) (lib.mkDefault config.identity.user);
+        Group = lib.mkIf (config.identity.group != null) (lib.mkDefault config.identity.group);
+        SupplementaryGroups = lib.mkIf (config.identity.groups != null && config.identity.groups != [ ]) (
+          lib.mkDefault config.identity.groups
+        );
       };
     };
   };
diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
index b0b49b98e500..c6ed92bb302e 100644
--- a/nixos/modules/system/service/systemd/system.nix
+++ b/nixos/modules/system/service/systemd/system.nix
@@ -10,6 +10,9 @@ let
   inherit (lib)
     concatMapAttrs
     mkOption
+    mkDefault
+    mkIf
+    mkMerge
     types
     concatLists
     mapAttrsToList
@@ -17,6 +20,8 @@ let
 
   portable-lib = lib.services;
 
+  identity-lib = import ./identity.nix { inherit lib; };
+
   dash =
     before: after:
     if after == "" then
@@ -60,11 +65,85 @@ let
       subServiceName: subService: makeUnits unitType (dash prefix subServiceName) subService
     ) service.services;
 
+  # Collect the resolved service identities into lists of NixOS users and
+  # groups definitions. Identities are resolved per service by ./identity.nix;
+  # services that inherit the identity of another service resolve to the same
+  # user and their entries are merged by `mkMerge`.
+  makeServiceIdentities =
+    service:
+    let
+      identity = service.identity;
+    in
+    [
+      {
+        users =
+          if identity.user == null || identity.user == "root" then
+            { }
+          else
+            {
+              "${identity.user}" = {
+                description = mkDefault "Modular service user";
+                isSystemUser = mkDefault true;
+                group = mkDefault identity.group;
+                uid = mkIf (identity.uid != null) (mkDefault identity.uid);
+                extraGroups = mkIf (identity.groups != [ ]) (mkDefault identity.groups);
+              };
+            };
+
+        groups =
+          { }
+          # The primary group. Skipped for root, whose group is already
+          # declared by NixOS.
+          // (
+            if identity.user == "root" then
+              { }
+            else if identity.group == null then
+              { }
+            else
+              {
+                "${identity.group}" = {
+                  gid = mkIf (identity.gid != null) (mkDefault identity.gid);
+                };
+              }
+          )
+          # Supplementary groups, with pinned gids where provided. `gids` is
+          # extended with nulls so that a length mismatch is reported by the
+          # `identity.gids` assertion instead of failing evaluation here.
+          // (
+            if identity.groups == null then
+              { }
+            else
+              lib.listToAttrs (
+                lib.imap0 (
+                  i: group:
+                  lib.nameValuePair group {
+                    gid = mkIf (identity.gids != null && identity.gids != [ ]) (
+                      mkDefault (lib.elemAt (identity.gids ++ lib.genList (_: null) (lib.length identity.groups)) i)
+                    );
+                  }
+                ) identity.groups
+              )
+          );
+      }
+    ]
+    ++ concatLists (mapAttrsToList (_: subService: makeServiceIdentities subService) service.services);
+
+  # All service identity entries, one per service, recursively.
+  allServiceIdentities = concatLists (
+    mapAttrsToList (_: service: makeServiceIdentities service) config.system.services
+  );
+
   modularServiceConfiguration = portable-lib.configure {
     serviceManagerPkgs = pkgs;
     extraRootModules = [
       ./service.nix
       ./config-data-path.nix
+      # Resolves each service's identity, and injects the absoluteServicePath
+      # service handles used by `identity.sameUser`.
+      (identity-lib.mkIdentityModule {
+        supported = true;
+        path = [ ];
+      })
     ];
     extraRootSpecialArgs = {
       systemdPackage = config.systemd.package;
@@ -112,5 +191,10 @@ in
     environment.etc = concatMapAttrs (
       serviceName: topLevelService: makeNixosEtcFiles serviceName topLevelService
     ) config.system.services;
+
+    # Service users and groups, collected from the resolved service identities.
+    users.users = mkMerge (map (i: i.users) allServiceIdentities);
+
+    users.groups = mkMerge (map (i: i.groups) allServiceIdentities);
   };
 }
diff --git a/nixos/modules/system/service/systemd/test.nix b/nixos/modules/system/service/systemd/test.nix
index abd192716b09..cdc13f131eca 100644
--- a/nixos/modules/system/service/systemd/test.nix
+++ b/nixos/modules/system/service/systemd/test.nix
@@ -5,6 +5,7 @@
   evalSystem,
   runCommand,
   hello,
+  lib,
   ...
 }:
 
@@ -13,6 +14,23 @@ let
     { lib, ... }:
     let
       hello' = lib.getExe hello;
+
+      # A composite module written once, imported at two different attribute
+      # paths: each instance resolves to its own tree's anchor.
+      reusableComposite =
+        { config, ... }:
+        {
+          process.argv = [ hello' ];
+          identity.sameUser = config.services.anchor;
+          services.anchor = {
+            process.argv = [ hello' ];
+            identity.user = "reusable-anchor";
+          };
+          services.worker = {
+            process.argv = [ hello' ];
+            identity.sameUser = config.services.anchor;
+          };
+        };
     in
     {
 
@@ -91,6 +109,68 @@ let
             config.systemd.lib.escapeSystemdExecArgs config.process.argv + " --systemd-unit %n";
         };
 
+      # Identity use cases, see ./identity.nix and
+      # https://github.com/NixOS/nixpkgs/issues/545287
+
+      # Nothing specified: on NixOS the service runs as root, preserving the
+      # traditional behavior of services without identity requests.
+      system.services.identity-default = {
+        process.argv = [ hello' ];
+      };
+
+      # User name specified, uid left to activation.
+      system.services.identity-named = {
+        process.argv = [ hello' ];
+        identity.user = "named-account";
+      };
+
+      # Only the uid pinned, the name is derived from the attribute path.
+      system.services.identity-uid-only = {
+        process.argv = [ hello' ];
+        identity.uid = 1530;
+      };
+
+      # Everything pinned down: user, uid, group, gid and a supplementary
+      # group with its gid.
+      system.services.identity-pinned = {
+        process.argv = [ hello' ];
+        identity = {
+          user = "pinned-account";
+          uid = 1520;
+          group = "pinned-group";
+          gid = 1521;
+          groups = [ "pinned-supp" ];
+          gids = [ 1522 ];
+        };
+      };
+
+      # Same-user constraints without pinning names or ids: anchor the user on
+      # a sub-service and reference it. `web` references the `v2` sub-service
+      # of its `api` sibling. References use service configuration *handles*,
+      # which work regardless of where a composite module is imported.
+      system.services.identity-composition = { config, ... }: {
+        process.argv = [ hello' ];
+        identity.sameUser = config.services.anchor;
+        services.anchor = {
+          process.argv = [ hello' ];
+          identity.user = "anchor-account";
+        };
+        services.api = {
+          process.argv = [ hello' ];
+          services.v2 = {
+            process.argv = [ hello' ];
+            identity.user = "api-v2-account";
+          };
+        };
+        services.web = {
+          process.argv = [ hello' ];
+          identity.sameUser = config.services.api.services.v2;
+        };
+      };
+
+      system.services.reusable-1.imports = [ reusableComposite ];
+      system.services.reusable-2.imports = [ reusableComposite ];
+
       # irrelevant stuff
       system.stateVersion = "25.05";
       fileSystems."/" = {
@@ -102,7 +182,436 @@ let
   );
 
   inherit (machine.config.system.build) toplevel;
+
+  # Identity checks, see ./identity.nix.
+  identityUsers = machine.config.users.users;
+  identityGroups = machine.config.users.groups;
+  identityUnit = name: machine.config.systemd.services."${name}".serviceConfig;
+
+  # Simulated platform without user support (like a process manager that
+  # cannot map users): all identity values resolve to null, even requests.
+  walklib = import ./identity.nix { inherit lib; };
+  noUsersConfigured = lib.services.configure {
+    serviceManagerPkgs = { };
+    extraRootModules = [
+      (walklib.mkIdentityModule {
+        supported = false;
+        path = [ ];
+      })
+    ];
+  };
+  supportedConfigured = lib.services.configure {
+    serviceManagerPkgs = { };
+    extraRootModules = [
+      (walklib.mkIdentityModule {
+        supported = true;
+        path = [ ];
+      })
+    ];
+  };
+  identityEval =
+    cfg-chunk:
+    lib.evalModules {
+      modules = [
+        {
+          options.testServices = lib.mkOption {
+            type = lib.types.attrsOf noUsersConfigured.serviceSubmodule;
+          };
+        }
+        cfg-chunk
+      ];
+    };
+  supportedEval =
+    cfg-chunk:
+    lib.evalModules {
+      modules = [
+        {
+          options.testServices = lib.mkOption {
+            type = lib.types.attrsOf supportedConfigured.serviceSubmodule;
+          };
+        }
+        cfg-chunk
+      ];
+    };
+  # Validate the identity interface in diverse scenarios: the portable
+  # interface plus ./identity.nix, without NixOS, to check the resolution
+  # rules directly.
+  scenarioChecks =
+    map
+      (scenario: {
+        name = scenario.name;
+        holds = scenario.value;
+      })
+      [
+        # Derived user name from the attribute path when an identity request
+        # is made.
+        {
+          name = "scenario-derived-user";
+          value =
+            let
+              id =
+                (supportedEval { testServices.from-path.identity.uid = 1234; })
+                .config.testServices.from-path.identity;
+            in
+            id.user == "svc-from-path" && id.group == "svc-from-path" && id.uid == 1234 && id.groups == [ ];
+        }
+        # No identity request at all: the service runs as root.
+        {
+          name = "scenario-default-root";
+          value =
+            let
+              id = (supportedEval { testServices.default = { }; }).config.testServices.default.identity;
+            in
+            id.user == "root" && id.group == "root" && id.uid == null && id.groups == [ ];
+        }
+        {
+          name = "scenario-named-user";
+          value =
+            (supportedEval { testServices.named.identity.user = "uno"; })
+            .config.testServices.named.identity.user == "uno";
+        }
+        # Referencing the parent service via a handle.
+        {
+          name = "scenario-parent-handle";
+          value =
+            let
+              id =
+                (supportedEval (
+                  { config, ... }:
+                  {
+                    testServices.app.identity.user = "sha";
+                    testServices.app.services.web.identity.sameUser = config.testServices.app;
+                  }
+                )).config.testServices.app.services.web.identity;
+            in
+            id.user == "sha" && id.group == "sha" && id.uid == null;
+        }
+        # Referencing a sibling sub-service via a handle.
+        {
+          name = "scenario-sibling-handle";
+          value =
+            let
+              id =
+                (supportedEval (
+                  { config, ... }:
+                  {
+                    testServices.app.services.worker.identity.user = "worker-aaa";
+                    testServices.app.services.web.identity.sameUser = config.testServices.app.services.worker;
+                  }
+                )).config.testServices.app.services.web.identity;
+            in
+            id.user == "worker-aaa" && id.group == "worker-aaa";
+        }
+        # Unsupported platform: all identity values resolve to null, even requests.
+        {
+          name = "scenario-unsupported-null";
+          value =
+            (identityEval {
+              testServices.a.identity.user = "rfc";
+              testServices.a.identity.uid = 1234;
+            }).config.testServices.a.identity == {
+              user = null;
+              uid = null;
+              group = null;
+              gid = null;
+              groups = null;
+              gids = null;
+              sameUser = null;
+            };
+        }
+        # `gids` without `groups` fails the pairing assertion; collected, not thrown.
+        {
+          name = "scenario-gids-only-assertion";
+          value =
+            let
+              assertions =
+                lib.services.getAssertions [ "a" ]
+                  (supportedEval {
+                    testServices.a.identity.gids = [ 1522 ];
+                  }).config.testServices.a;
+            in
+            lib.filter (ass: !ass.assertion) assertions != [ ];
+        }
+      ];
+
+  # Identity checks. Values are read lazily and checked below; the failure
+  # report lists every violated check.
+  identityChecks =
+    map
+      (identity: {
+        name = identity.name;
+        holds = identity.value;
+      })
+      [
+        {
+          name = "default-user-root";
+          value = machine.config.system.services.identity-default.identity.user == "root";
+        }
+        {
+          name = "default-group-root";
+          value = machine.config.system.services.identity-default.identity.group == "root";
+        }
+        {
+          name = "default-no-derived-user";
+          value = !(identityUsers ? "svc-identity-default");
+        }
+        {
+          name = "named-user-exists";
+          value = identityUsers ? "named-account";
+        }
+        {
+          name = "named-user-uid-idless";
+          value = identityUsers.named-account.uid == null;
+        }
+        {
+          name = "named-user-group";
+          value = identityUsers.named-account.group == "named-account";
+        }
+        {
+          name = "uid-only-user-exists";
+          value = identityUsers ? "svc-identity-uid-only";
+        }
+        {
+          name = "uid-only-pinned";
+          value = identityUsers.svc-identity-uid-only.uid == 1530;
+        }
+        {
+          name = "uid-only-private-group";
+          value = identityUsers.svc-identity-uid-only.group == "svc-identity-uid-only";
+        }
+        {
+          name = "pinned-uid";
+          value = identityUsers.pinned-account.uid == 1520;
+        }
+        {
+          name = "pinned-group";
+          value = identityUsers.pinned-account.group == "pinned-group";
+        }
+        {
+          name = "pinned-extra-groups";
+          value = identityUsers.pinned-account.extraGroups == [ "pinned-supp" ];
+        }
+        {
+          name = "pinned-is-system";
+          value = identityUsers.pinned-account.isSystemUser == true;
+        }
+        {
+          name = "pinned-group-gid";
+          value = identityGroups.pinned-group.gid == 1521;
+        }
+        {
+          name = "pinned-supp-gid";
+          value = identityGroups.pinned-supp.gid == 1522;
+        }
+        {
+          name = "anchor-user-exists";
+          value = identityUsers ? "anchor-account";
+        }
+        {
+          name = "api-v2-user-exists";
+          value = identityUsers ? "api-v2-account";
+        }
+        {
+          name = "no-derived-composition-user";
+          value = !(identityUsers ? "svc-identity-composition");
+        }
+        {
+          name = "no-derived-web-user";
+          value = !(identityUsers ? "svc-identity-composition-web");
+        }
+        {
+          name = "no-derived-named-user";
+          value = !(identityUsers ? "svc-identity-named");
+        }
+        {
+          name = "no-derived-apiv2-user";
+          value = !(identityUsers ? "svc-identity-composition-api-v2");
+        }
+        {
+          name = "reusable-anchor-exists";
+          value = identityUsers ? "reusable-anchor";
+        }
+        # Both composite instances resolve to their own tree's anchor user.
+        {
+          name = "no-derived-reusable-users";
+          value = !(identityUsers ? "svc-reusable-1") && !(identityUsers ? "svc-reusable-2");
+        }
+
+        # The built-in absoluteServicePath handles.
+        {
+          name = "path-of-top-level";
+          value =
+            machine.config.system.services.identity-composition.absoluteServicePath
+            == [ "identity-composition" ];
+        }
+        {
+          name = "path-of-subservice";
+          value =
+            machine.config.system.services.identity-composition.services.anchor.absoluteServicePath == [
+              "identity-composition"
+              "anchor"
+            ];
+        }
+        {
+          name = "path-of-reusable-anchor";
+          value =
+            machine.config.system.services."reusable-1".services.anchor.absoluteServicePath == [
+              "reusable-1"
+              "anchor"
+            ];
+        }
+      ];
+
+  unitText = name: machine.config.systemd.units."${name}.service".text;
+
+  unitTextChecks =
+    map
+      (unitText: {
+        name = unitText.name;
+        holds = unitText.value;
+      })
+      [
+        {
+          name = "text-default-user";
+          value = builtins.match ".*User=root.*" (unitText "identity-default") != null;
+        }
+        {
+          name = "text-default-group";
+          value = builtins.match ".*Group=root.*" (unitText "identity-default") != null;
+        }
+        {
+          name = "text-named-user";
+          value = builtins.match ".*User=named-account.*" (unitText "identity-named") != null;
+        }
+        {
+          name = "text-uid-only-user";
+          value = builtins.match ".*User=svc-identity-uid-only.*" (unitText "identity-uid-only") != null;
+        }
+        {
+          name = "text-pinned-user";
+          value = builtins.match ".*User=pinned-account.*" (unitText "identity-pinned") != null;
+        }
+        {
+          name = "text-pinned-group";
+          value = builtins.match ".*Group=pinned-group.*" (unitText "identity-pinned") != null;
+        }
+        {
+          name = "text-pinned-supp";
+          value = builtins.match ".*SupplementaryGroups=pinned-supp.*" (unitText "identity-pinned") != null;
+        }
+        {
+          name = "text-composition-user";
+          value = builtins.match ".*User=anchor-account.*" (unitText "identity-composition") != null;
+        }
+        {
+          name = "text-anchor-user";
+          value = builtins.match ".*User=anchor-account.*" (unitText "identity-composition-anchor") != null;
+        }
+        {
+          name = "text-apiv2-user";
+          value = builtins.match ".*User=api-v2-account.*" (unitText "identity-composition-api-v2") != null;
+        }
+        {
+          name = "text-web-user";
+          value = builtins.match ".*User=api-v2-account.*" (unitText "identity-composition-web") != null;
+        }
+        {
+          name = "text-reuse1-composite";
+          value = builtins.match ".*User=reusable-anchor.*" (unitText "reusable-1") != null;
+        }
+        {
+          name = "text-reuse1-anchor";
+          value = builtins.match ".*User=reusable-anchor.*" (unitText "reusable-1-anchor") != null;
+        }
+        {
+          name = "text-reuse1-worker";
+          value = builtins.match ".*User=reusable-anchor.*" (unitText "reusable-1-worker") != null;
+        }
+        {
+          name = "text-reuse2-worker";
+          value = builtins.match ".*User=reusable-anchor.*" (unitText "reusable-2-worker") != null;
+        }
+      ];
+
+  unitChecks =
+    map
+      (unit: {
+        name = unit.name;
+        holds = unit.value;
+      })
+      [
+        {
+          name = "unit-default-user";
+          value = (identityUnit "identity-default").User == "root";
+        }
+        {
+          name = "unit-default-group";
+          value = (identityUnit "identity-default").Group == "root";
+        }
+        {
+          name = "unit-named-user";
+          value = (identityUnit "identity-named").User == "named-account";
+        }
+        {
+          name = "unit-uid-only-user";
+          value = (identityUnit "identity-uid-only").User == "svc-identity-uid-only";
+        }
+        {
+          name = "unit-pinned-user";
+          value = (identityUnit "identity-pinned").User == "pinned-account";
+        }
+        {
+          name = "unit-pinned-group";
+          value = (identityUnit "identity-pinned").Group == "pinned-group";
+        }
+        {
+          name = "unit-pinned-supp";
+          value = (identityUnit "identity-pinned").SupplementaryGroups == [ "pinned-supp" ];
+        }
+        {
+          name = "unit-composition-user";
+          value = (identityUnit "identity-composition").User == "anchor-account";
+        }
+        {
+          name = "unit-anchor-user";
+          value = (identityUnit "identity-composition-anchor").User == "anchor-account";
+        }
+        {
+          name = "unit-apiv2-user";
+          value = (identityUnit "identity-composition-api-v2").User == "api-v2-account";
+        }
+        {
+          name = "unit-web-user";
+          value = (identityUnit "identity-composition-web").User == "api-v2-account";
+        }
+        # Both instances of the reusable composite resolve to their own anchor.
+        {
+          name = "unit-reuse1-composite";
+          value = (identityUnit "reusable-1").User == "reusable-anchor";
+        }
+        {
+          name = "unit-reuse1-anchor";
+          value = (identityUnit "reusable-1-anchor").User == "reusable-anchor";
+        }
+        {
+          name = "unit-reuse1-worker";
+          value = (identityUnit "reusable-1-worker").User == "reusable-anchor";
+        }
+        {
+          name = "unit-reuse2-worker";
+          value = (identityUnit "reusable-2-worker").User == "reusable-anchor";
+        }
+      ];
+
+  failedChecks = map (checks: checks.name) (
+    lib.filter (filteredChecks: !filteredChecks.holds) (
+      identityChecks ++ unitChecks ++ unitTextChecks ++ scenarioChecks
+    )
+  );
 in
+assert lib.throwIf (failedChecks != [ ]) (
+  "modular services identity: failed checks: " + lib.concatStringsSep ", " failedChecks
+) true;
 runCommand "test-modular-service-systemd-units"
   {
     passthru = {
@@ -140,6 +649,25 @@ runCommand "test-modular-service-systemd-units"
       [[ ! -e ${toplevel}/etc/systemd/system/foo.socket ]]
       [[ ! -e ${toplevel}/etc/systemd/system/bar.socket ]]
       [[ ! -e ${toplevel}/etc/systemd/system/bar-db.socket ]]
+
+      # Identity: services run as the resolved user/group.
+      grep -F 'User=root' ${toplevel}/etc/systemd/system/identity-default.service >/dev/null
+      grep -F 'Group=root' ${toplevel}/etc/systemd/system/identity-default.service >/dev/null
+      grep -F 'User=named-account' ${toplevel}/etc/systemd/system/identity-named.service >/dev/null
+      grep -F 'User=svc-identity-uid-only' ${toplevel}/etc/systemd/system/identity-uid-only.service >/dev/null
+      grep -F 'User=pinned-account' ${toplevel}/etc/systemd/system/identity-pinned.service >/dev/null
+      grep -F 'Group=pinned-group' ${toplevel}/etc/systemd/system/identity-pinned.service >/dev/null
+      grep -F 'SupplementaryGroups=pinned-supp' ${toplevel}/etc/systemd/system/identity-pinned.service >/dev/null
+      grep -F 'User=anchor-account' ${toplevel}/etc/systemd/system/identity-composition.service >/dev/null
+      grep -F 'User=anchor-account' ${toplevel}/etc/systemd/system/identity-composition-anchor.service >/dev/null
+      grep -F 'Group=anchor-account' ${toplevel}/etc/systemd/system/identity-composition-anchor.service >/dev/null
+      grep -F 'User=api-v2-account' ${toplevel}/etc/systemd/system/identity-composition-api-v2.service >/dev/null
+      grep -F 'User=api-v2-account' ${toplevel}/etc/systemd/system/identity-composition-web.service >/dev/null
+      # Both instances of the reusable composite share their own tree's anchor.
+      grep -F 'User=reusable-anchor' ${toplevel}/etc/systemd/system/reusable-1.service >/dev/null
+      grep -F 'User=reusable-anchor' ${toplevel}/etc/systemd/system/reusable-1-anchor.service >/dev/null
+      grep -F 'User=reusable-anchor' ${toplevel}/etc/systemd/system/reusable-1-worker.service >/dev/null
+      grep -F 'User=reusable-anchor' ${toplevel}/etc/systemd/system/reusable-2-worker.service >/dev/null
     )
     echo 🐬👍
     touch $out
diff --git a/nixos/tests/system-services-compliance.nix b/nixos/tests/system-services-compliance.nix
index 433a2fb7c629..dd37b76b3b5b 100644
--- a/nixos/tests/system-services-compliance.nix
+++ b/nixos/tests/system-services-compliance.nix
@@ -49,6 +49,12 @@ let
         _class = "nixosTest";
         inherit name;
         nodes.machine.system.services = services;
+        # Services may run as root or as dedicated users, depending on their
+        # identity requests; each of them creates its own subdirectory of
+        # sharedDir, so it must be writable by all of them.
+        nodes.machine.systemd.tmpfiles.rules = [
+          "d ${sharedDir} 1777 root root -"
+        ];
         testScript = ''
           machine.wait_for_unit("multi-user.target")
           machine.succeed("${testExe}")
diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
index 2349e9e96a8f..bddf0be84cea 100644
--- a/pkgs/build-support/testers/modular-service-compliance.nix
+++ b/pkgs/build-support/testers/modular-service-compliance.nix
@@ -21,6 +21,48 @@
 
 let
 
+  /**
+    The identity requests exercised by the identity compliance checks: every
+    portable identity option pinned at once. Eval-level only; never deployed,
+    so the pinned ids need not be free on the target platform.
+  */
+  identityRequests = {
+    user = "compliance-user";
+    uid = 1400;
+    group = "compliance-group";
+    gid = 1401;
+    groups = [ "compliance-supp" ];
+    gids = [ 1402 ];
+  };
+
+  /**
+    A composite service exercising `identity.sameUser`: the anchor pins a user
+    name, `shared` references it without further requests, and `weak`
+    references it while also requesting a user, which must take precedence
+    over the reference while unset values still come from it. `argvFor` builds
+    the ExecStart argv for each service (which does not affect the
+    resolution).
+  */
+  identityTree =
+    argvFor:
+    { config, ... }:
+    {
+      process.argv = argvFor "identity-test";
+      services.anchor = {
+        process.argv = argvFor "identity-anchor";
+        identity.user = "compliance-anchor";
+      };
+      services.shared = {
+        process.argv = argvFor "identity-shared";
+        identity.sameUser = config.services.anchor;
+      };
+      services.weak = {
+        process.argv = argvFor "identity-weak";
+        identity.sameUser = config.services.anchor;
+        identity.user = "compliance-override";
+      };
+    };
+
   /**
     A successful evaluation to be probed by evalTestDefs
   */
@@ -52,9 +94,152 @@ let
           process.reloadSignal = "HUP";
         };
       };
+
+      # Services exercising the identity (user/group) contract.
+      identity-plain.process.argv = [ "${coreutils}/bin/true" ];
+      identity-pinned = {
+        process.argv = [ "${coreutils}/bin/true" ];
+        identity = identityRequests;
+      };
+      identity-test = identityTree (_: [ "${coreutils}/bin/true" ]);
     };
   };
 
+  /**
+    Whether the integration supports user accounts, probed by reading the
+    resolved identity of a service that makes no requests: on user-supporting
+    platforms the default resolves to a non-null user name (the exact default
+    is integration-specific), and on platforms without user support it
+    resolves to `null`. An integration that does not resolve identities at all
+    also probes as unsupported here, and is caught by
+    testIdentityUnsupportedNull.
+  */
+  userSupport =
+    let
+      plain-identity = evalResult.config.identity-plain or { };
+      v = if plain-identity ? identity then plain-identity.identity.user else null;
+    in
+    v != null;
+
+  identityEvalTestDefs =
+    let
+      c = evalResult.config;
+    in
+    {
+      # The service manager injects the built-in, read-only
+      # `absoluteServicePath` on every service: the tag that makes a service
+      # configuration referenceable by `identity.sameUser`. Its value is the
+      # service's attribute path, as a list of attribute names.
+      testIdentityHandleTopLevel = {
+        expr =
+          c.identity-plain ? absoluteServicePath
+          && c.identity-plain.absoluteServicePath == [ "identity-plain" ];
+        expected = true;
+      };
+
+      testIdentityHandleSubService = {
+        expr =
+          c.identity-test ? services
+          && c.identity-test.services ? anchor
+          &&
+            c.identity-test.services.anchor.absoluteServicePath == [
+              "identity-test"
+              "anchor"
+            ];
+        expected = true;
+      };
+    }
+    // (
+      if userSupport then
+        {
+          # Default resolution: a service that makes no identity request
+          # resolves to a non-null default user (integration-specific), with a
+          # group named after the user, ids left to the platform, and no
+          # supplementary groups.
+          testIdentityDefaultUser = {
+            expr = c.identity-plain.identity.user != null;
+            expected = true;
+          };
+
+          testIdentityDefaultGroup = {
+            expr = c.identity-plain.identity.group == c.identity-plain.identity.user;
+            expected = true;
+          };
+
+          testIdentityDefaultIdless = {
+            expr = c.identity-plain.identity.uid == null && c.identity-plain.identity.gid == null;
+            expected = true;
+          };
+
+          testIdentityDefaultNoSupplementary = {
+            expr = c.identity-plain.identity.groups == [ ] && c.identity-plain.identity.gids == [ ];
+            expected = true;
+          };
+
+          # Requests are resolved to exactly the requested values.
+          testIdentityRequestsHonored = {
+            expr = removeAttrs c.identity-pinned.identity [ "sameUser" ] == identityRequests;
+            expected = true;
+          };
+
+          # `identity.sameUser`: the referencing service resolves to the
+          # referenced service's resolved identity.
+          testIdentitySameUser = {
+            expr =
+              c.identity-test.services.shared.identity.user == c.identity-test.services.anchor.identity.user
+              && c.identity-test.services.shared.identity.group == c.identity-test.services.anchor.identity.group;
+            expected = true;
+          };
+
+          # Unset requests come from the reference (the anchor pins no uid).
+          testIdentitySameUserUidFromRef = {
+            expr = c.identity-test.services.shared.identity.uid == c.identity-test.services.anchor.identity.uid;
+            expected = true;
+          };
+
+          # Options set on the referencing service take precedence over the
+          # reference; unset ones still come from it.
+          testIdentitySameUserPrecedence = {
+            expr =
+              c.identity-test.services.weak.identity.user == "compliance-override"
+              && c.identity-test.services.weak.identity.group == c.identity-test.services.anchor.identity.user;
+            expected = true;
+          };
+
+          # `identity.gids` must be empty or pair positionally with
+          # `identity.groups`. The constraint is enforced when the evaluation
+          # fails, or when a failing assertion is collected on the service.
+          testIdentityGidsGroupsEnforced = {
+            expr =
+              let
+                outcome = conflictEval.config.identity-gids-mismatch or { };
+              in
+              outcome ? assertions && lib.any (a: !a.assertion) outcome.assertions;
+            expected = true;
+          };
+        }
+      else
+        {
+          # Without user support, every value resolves to `null`, even
+          # explicit requests.
+          testIdentityUnsupportedNull = {
+            expr =
+              c.identity-pinned ? identity
+              &&
+                c.identity-pinned.identity == {
+                  user = null;
+                  uid = null;
+                  group = null;
+                  gid = null;
+                  groups = null;
+                  gids = null;
+                  sameUser = null;
+                };
+            expected = true;
+          };
+        }
+    );
+
   evalTestDefs =
     let
       c = evalResult.config.svc;
@@ -149,7 +334,8 @@ let
         } failingEval.config.failing.assertions;
         expected = true;
       };
-    };
+    }
+    // identityEvalTestDefs;
 
   conflictEval = evalConfig {
     services = {
@@ -158,6 +344,13 @@ let
         process.reloadSignal = "HUP";
         process.reloadCommand = "${coreutils}/bin/kill -HUP $MAINPID";
       };
+
+      # `identity.gids` without `identity.groups`: the mismatch must be
+      # enforced, not silently ignored. checkDrv is never built for this eval.
+      identity-gids-mismatch = {
+        process.argv = [ "${coreutils}/bin/true" ];
+        identity.gids = [ 1522 ];
+      };
     };
   };
 
@@ -207,6 +400,22 @@ let
     while true; do "${coreutils}/bin/sleep" 1; done
   '';
 
+  /**
+    A service script that records the user and group it actually runs as, next
+    to its pid, then sleeps forever. Used by the identity integration test;
+    `${sharedDir}` must be writable by the service's user. The pid file is
+    written last, marking the identity as recorded.
+  */
+  identitySvc = writeShellScript "${namePrefix}-identity-svc" ''
+    id="$1"; shift
+    dir="${sharedDir}/$id"
+    mkdir -p "$dir"
+    ${coreutils}/bin/id -un > "$dir/own-user"
+    ${coreutils}/bin/id -gn > "$dir/own-group"
+    echo "$$" > "$dir/pid"
+    exec "${coreutils}/bin/sleep" infinity
+  '';
+
   mkArgv =
     id: extraArgs:
     [
@@ -249,6 +458,29 @@ let
       inherit text;
     });
 
+  /**
+    The identity of the identityTree services, as resolved by the
+    integration: the expectations of the identity integration test.
+  */
+  identityResolved = evalResult.config.identity-test;
+
+  /**
+    Shell snippet: wait for a service to start, then check that it records
+    itself as running as the given resolved user and group.
+  */
+  checkOwnIdentity =
+    id: expectedUser: expectedGroup:
+    waitAndCheck id [ ]
+    + ''
+      ownUser="$(cat "${sharedDir}/${id}/own-user")"
+      test "$ownUser" = ${lib.escapeShellArg expectedUser} \
+        || { echo "${id}: runs as user $ownUser, expected ${expectedUser}"; exit 1; }
+      ownGroup="$(cat "${sharedDir}/${id}/own-group")"
+      test "$ownGroup" = ${lib.escapeShellArg expectedGroup} \
+        || { echo "${id}: runs as group $ownGroup, expected ${expectedGroup}"; exit 1; }
+      echo "${id}: runs as ${expectedUser}:${expectedGroup}"
+    '';
+
   # The reload runtime test's service tree. The reloadable unit is the *sub*-service,
   # so its name path `[ "reload" "inner" ]` handed to `callReload` exercises the
   # integration's nested unit naming (NixOS dash-joins to `reload-inner.service`).
@@ -366,6 +598,32 @@ in
       echo "reload: reload observed"
     '';
   };
+}
+// lib.optionalAttrs userSupport {
+  # Identity: the services actually run as the resolved identity. Not
+  # meaningful on platforms without user support, where all identity values
+  # resolve to `null`.
+  identity = mkTest {
+    name = "${namePrefix}-identity";
+    services = {
+      identity-test = identityTree (id: [
+        identitySvc
+        id
+      ]);
+    };
+    testExe = mkTestScript "identity" (
+      checkOwnIdentity "identity-test" identityResolved.identity.user identityResolved.identity.group
+      +
+        checkOwnIdentity "identity-anchor" identityResolved.services.anchor.identity.user
+          identityResolved.services.anchor.identity.group
+      +
+        checkOwnIdentity "identity-shared" identityResolved.services.shared.identity.user
+          identityResolved.services.shared.identity.group
+      +
+        checkOwnIdentity "identity-weak" identityResolved.services.weak.identity.user
+          identityResolved.services.weak.identity.group
+    );
+  };
 
   # See also the manual compliance items in doc/build-helpers/testers.chapter.md.
 }
