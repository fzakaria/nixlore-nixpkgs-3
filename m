From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] sourcehut: work on new module
Date: Fri, 19 Jul 2019 22:17:20 +0000
Message-ID: <65109.patch.0dfe29fcf9b7@nixpkgs.nixlore.dev>
In-Reply-To: <65109@nixpkgs.nixlore.dev>
References: <65109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65109/commits/0dfe29fcf9b7f37df66b6e97502ee4e01493c5a3
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   2 +-
 nixos/modules/services/misc/sourcehut.nix     | 571 ++++++++++++++++++
 .../services/misc/sourcehut/builds.nix        | 169 ------
 .../services/misc/sourcehut/default.nix       | 489 ---------------
 .../services/misc/sourcehut/dispatch.nix      |  70 ---
 .../misc/sourcehut/generate-config.nix        | 175 ------
 nixos/modules/services/misc/sourcehut/git.nix | 116 ----
 .../services/misc/sourcehut/helpers.nix       | 164 -----
 nixos/modules/services/misc/sourcehut/hg.nix  |  84 ---
 .../modules/services/misc/sourcehut/lists.nix | 117 ----
 nixos/modules/services/misc/sourcehut/man.nix |  55 --
 .../modules/services/misc/sourcehut/meta.nix  | 168 ------
 .../modules/services/misc/sourcehut/todo.nix  |  47 --
 13 files changed, 572 insertions(+), 1655 deletions(-)
 create mode 100644 nixos/modules/services/misc/sourcehut.nix
 delete mode 100644 nixos/modules/services/misc/sourcehut/builds.nix
 delete mode 100644 nixos/modules/services/misc/sourcehut/default.nix
 delete mode 100644 nixos/modules/services/misc/sourcehut/dispatch.nix
 delete mode 100644 nixos/modules/services/misc/sourcehut/generate-config.nix
 delete mode 100644 nixos/modules/services/misc/sourcehut/git.nix
 delete mode 100644 nixos/modules/services/misc/sourcehut/helpers.nix
 delete mode 100644 nixos/modules/services/misc/sourcehut/hg.nix
 delete mode 100644 nixos/modules/services/misc/sourcehut/lists.nix
 delete mode 100644 nixos/modules/services/misc/sourcehut/man.nix
 delete mode 100644 nixos/modules/services/misc/sourcehut/meta.nix
 delete mode 100644 nixos/modules/services/misc/sourcehut/todo.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b3d3034cc833..1150095200f1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -491,8 +491,8 @@
   ./services/misc/siproxd.nix
   ./services/misc/snapper.nix
   ./services/misc/sonarr.nix
+  ./services/misc/sourcehut.nix
   ./services/misc/spice-vdagentd.nix
-  ./services/misc/sourcehut/default.nix
   ./services/misc/ssm-agent.nix
   ./services/misc/sssd.nix
   ./services/misc/subsonic.nix
diff --git a/nixos/modules/services/misc/sourcehut.nix b/nixos/modules/services/misc/sourcehut.nix
new file mode 100644
index 000000000000..75a517ee184e
--- /dev/null
+++ b/nixos/modules/services/misc/sourcehut.nix
@@ -0,0 +1,571 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let
+  cfg = config.services.sourcehut;
+
+  # Specialized python containing all the modules
+  python = pkgs.sourcehut.python.withPackages (ps: with ps; [
+    gunicorn
+    # Sourcehut services
+    buildsrht dispatchsrht gitsrht hgsrht listssrht mansrht
+    metasrht pastesrht todosrht
+  ]);
+
+  baseSrHtServiceOpts = service: {
+    user = mkOption {
+      type = types.str;
+      default = service;
+      description = ''
+        The user for ${service}.
+      '';
+    };
+  };
+in {
+  options.services.sourcehut = {
+    buildsrht = baseSrHtServiceOpts "buildsrht";
+    dispatchsrht = baseSrHtServiceOpts "dispatchsrht";
+    gitsrht = baseSrHtServiceOpts "gitsrht";
+    hgsrht = baseSrHtServiceOpts "hgsrht";
+    listssrht = baseSrHtServiceOpts "listssrht";
+    mansrht = baseSrHtServiceOpts "mansrht";
+    metasrht = baseSrHtServiceOpts "metasrht";
+    pastesrht = baseSrHtServiceOpts "pastesrht";
+    todosrht = baseSrHtServiceOpts "todosrht";
+
+    enable = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enable sourcehut - git hosting, continuous integration, mailing list, ticket tracking,
+        task dispatching, wiki and account management services.
+      '';
+    };
+
+    services = mkOption {
+      type = types.nonEmptyListOf (types.enum [ "build" "dispatch" "git" "hg" "lists" "man" "meta" "paste" "todo" ]);
+      default = [ "meta" ];
+      # default = [ "builds" "dispatch" "git" "hg" "lists" "man" "meta" "paste" "todo" ];
+      description = ''
+        Services to enable on the sourcehut network.
+      '';
+    };
+
+    statePath = mkOption {
+      type = types.path;
+      default = "/var/sourcehut";
+      description = ''
+        The root state directory for the sourcehut network.
+      '';
+    };
+
+    migrateOnUpgrade = mkOption {
+      type = types.enum [ "yes" "no" ];
+      default = "yes";
+      description = ''
+        Automatically run migrations on package upgrades.
+      '';
+    };
+
+    settings = mkOption {
+      type = with types; attrsOf (attrsOf (nullOr (either bool (either int (either float (either str path))))));
+      default = {};
+      description = ''
+        The configuration for the sourcehut network.
+      '';
+    };
+  };
+
+  config = let
+    pgSuperUser = config.services.postgresql.superUser;
+  in mkMerge [
+    (mkIf cfg.enable {
+      assertions =
+        [
+          { assertion = cfg.enable -> elem "meta" cfg.services;
+            message = "The sourcehut network needs the meta service."; }
+        ];
+
+      environment.etc."sr.ht/config.ini".text = let
+        mkKeyValue = key: v: let
+          isPath = v: builtins.typeOf v == "path";
+
+          value =
+            if null == v        then ""
+            else if true == v   then "yes"
+            else if false == v  then "no"
+            else if isInt v     then toString v
+            else if isString v  then toString v
+            else if isPath v    then toString v
+            else abort "sourcehut.mkKeyValue: unexpected type (v = ${v})";
+        in "${toString key}=${value}";
+      in generators.toINI { inherit mkKeyValue; } config.services.sourcehut.settings;
+
+      services = {
+        # PostgreSQL server
+        postgresql.enable = true;
+        # Mail server
+        postfix.enable = true;
+        # Cron daemon
+        cron.enable = true;
+        # Redis server
+        redis = {
+          enable = true;
+          port = 6379;
+          # TODO: localhost
+          bind = "127.0.0.1";
+          # TODO: More like 2?
+          databases = 8;
+        };
+
+        sourcehut.settings = {
+          # The name of your network of sr.ht-based sites
+          "sr.ht".site-name = "sourcehut";
+          # The top-level info page for your site
+          "sr.ht".site-info = "https://sourcehut.org";
+          # {{ site-name }}, {{ site-blurb }}
+          "sr.ht".site-blurb = "the hacker's forge";
+          # If this != production, we add a banner to each page
+          "sr.ht".environment = "development";
+          # Contact information for the site owners
+          "sr.ht".owner-name = "Drew DeVault";
+          "sr.ht".owner-email = "sir@cmpwn.com";
+          # The source code for your fork of sr.ht
+          "sr.ht".source-url = "https://git.sr.ht/~sircmpwn/srht";
+          # A secret key to encrypt session cookies with
+          "sr.ht".secret-key = "CHANGEME";
+
+          # Outgoing SMTP settings
+          mail.smtp-host = null;
+          mail.smtp-port = null;
+          mail.smtp-user = null;
+          mail.smtp-password = null;
+          mail.smtp-from = null;
+          # Application exceptions are emailed to this address
+          mail.error-to = null;
+          mail.error-from = null;
+          # Your PGP key information (DO NOT mix up pub and priv here)
+          # You must remove the password from your secret key, if present.
+          # You can do this with gpg --edit-key [key-id], then use the passwd
+          # command and do not enter a new password.
+          mail.pgp-privkey = null;
+          mail.pgp-pubkey = null;
+          mail.pgp-key-id = null;
+
+          # base64-encoded Ed25519 key for signing webhook payloads. This should be
+          # consistent for all *.sr.ht sites, as we'll use this key to verify signatures
+          # from other sites in your network.
+          #
+          # Use the srht-webhook-keygen command to generate a key.
+          webhooks.private-key = null;
+
+          # URL builds.sr.ht is being served at (protocol://domain)
+          "builds.sr.ht".origin = "http://builds.sr.ht.local";
+          # Address and port to bind the debug server to
+          "builds.sr.ht".debug-host = "0.0.0.0";
+          "builds.sr.ht".debug-port = 5002;
+          # Configures the SQLAlchemy connection string for the database.
+          "builds.sr.ht".connection-string = "postgresql://postgres@localhost/builds.sr.ht";
+          # Set to "yes" to automatically run migrations on package upgrade.
+          # "builds.sr.ht".migrate-on-upgrade = "yes";
+          "builds.sr.ht".migrate-on-upgrade = mkDefault cfg.migrateOnUpgrade;
+          # The redis connection used for the Celery worker (configure this on both the
+          # master and workers)
+          "builds.sr.ht".redis = "redis://localhost:6379/0";
+          # builds.sr.ht's OAuth client ID and secret for meta.sr.ht
+          # Register your client at meta.example.org/oauth
+          "builds.sr.ht".oauth-client-id = null;
+          "builds.sr.ht".oauth-client-secret = null;
+
+          # These config options are only necessary for systems running a build runner
+          # Name of this build runner
+          "builds.sr.ht::worker".name = "runner.sr.ht.local";
+          # Path to write build logs
+          "builds.sr.ht::worker".buildlogs = ./logs;
+          # Path to the build images
+          "builds.sr.ht::worker".images = ./images;
+          # In production you should NOT put the build user in the docker group. Instead,
+          # make a scratch user who is and write a sudoers or doas.conf file that allows
+          # them to execute just the control command, then update this config option. For
+          # example:
+          #
+          #   doas -u docker /var/lib/images/control
+          #
+          # Assuming doas.conf looks something like this:
+          #
+          #   permit nopass builds as docker cmd /var/lib/images/control
+          #
+          # For more information about the security model of builds.sr.ht, visit the wiki:
+          #
+          #   https://man.sr.ht/builds.sr.ht/security
+          "builds.sr.ht::worker".controlcmd = ./images/control;
+          # Max build duration. See https://golang.org/pkg/time/#ParseDuration
+          "builds.sr.ht::worker".timeout = "45m";
+
+          # URL dispatch.sr.ht is being served at (protocol://domain)
+          "dispatch.sr.ht".origin = "http://dispatch.sr.ht.local";
+          # Address and port to bind the debug server to
+          "dispatch.sr.ht".debug-host = "0.0.0.0";
+          "dispatch.sr.ht".debug-port = 5005;
+          # Configures the SQLAlchemy connection string for the database.
+          "dispatch.sr.ht".connection-string = "postgresql://postgres@localhost/dispatch.sr.ht";
+          # Set to "yes" to automatically run migrations on package upgrade.
+          # "dispatch.sr.ht".migrate-on-upgrade = "yes";
+          "dispatch.sr.ht".migrate-on-upgrade = cfg.migrateOnUpgrade;
+          # dispatch.sr.ht's OAuth client ID and secret for meta.sr.ht
+          # Register your client at meta.example.org/oauth
+          "dispatch.sr.ht".oauth-client-id = null;
+          "dispatch.sr.ht".oauth-client-secret = null;
+
+          # Fill this in with a registered GitHub OAuth client to enable GitHub
+          # integration
+          "dispatch.sr.ht::github".oauth-client-id = null;
+          "dispatch.sr.ht::github".oauth-client-secret = null;
+
+          # URL git.sr.ht is being served at (protocol://domain)
+          "git.sr.ht".origin = "http://git.sr.ht.local";
+          # Address and port to bind the debug server to
+          "git.sr.ht".debug-host = "0.0.0.0";
+          "git.sr.ht".debug-port = 5001;
+          # Configures the SQLAlchemy connection string for the database.
+          "git.sr.ht".connection-string = "postgresql://postgres@localhost/git.sr.ht";
+          # Set to "yes" to automatically run migrations on package upgrade.
+          # "git.sr.ht".migrate-on-upgrade = "yes";
+          "git.sr.ht".migrate-on-upgrade = cfg.migrateOnUpgrade;
+          # The redis connection used for the webhooks worker
+          "git.sr.ht".webhooks = "redis://localhost:6379/1";
+          # A post-update script which is installed in every git repo.
+          "git.sr.ht".post-update-script = /usr/bin/gitsrht-update-hook;
+          # git.sr.ht's OAuth client ID and secret for meta.sr.ht
+          # Register your client at meta.example.org/oauth
+          "git.sr.ht".oauth-client-id = "CHANGEME";
+          "git.sr.ht".oauth-client-secret = "CHANGEME";
+          # Path to git repositories on disk
+          "git.sr.ht".repos = /var/lib/git;
+
+          # The authorized keys hook uses this to dispatch to various handlers
+          # The format is a program to exec into as the key, and the user to match as the
+          # value. When someone tries to log in as this user, this program is executed
+          # and is expected to omit an AuthorizedKeys file.
+          #
+          # Uncomment the relevant lines to enable the various sr.ht dispatchers.
+          "git.sr.ht::dispatch"."/usr/bin/gitsrht-keys" = "git:git";
+          # "git.sr.ht::dispatch"."/usr/bin/man-srht-keys" = "man:man";
+
+          # URL hg.sr.ht is being served at (protocol://domain)
+          "hg.sr.ht".origin = "http://hg.sr.ht.local";
+          # Address and port to bind the debug server to
+          "hg.sr.ht".debug-host = "0.0.0.0";
+          "hg.sr.ht".debug-port = 5010;
+          # Configures the SQLAlchemy connection string for the database.
+          "hg.sr.ht".connection-string = "postgresql://postgres@localhost/hg.sr.ht";
+          # The redis connection used for the webhooks worker
+          "hg.sr.ht".webhooks = "redis://localhost:6379/1";
+          # A post-update script which is installed in every mercurial repo.
+          "hg.sr.ht".changegroup-script = /usr/bin/hgsrht-hook-changegroup;
+          # hg.sr.ht's OAuth client ID and secret for meta.sr.ht
+          # Register your client at meta.example.org/oauth
+          "hg.sr.ht".oauth-client-id = "CHANGEME";
+          "hg.sr.ht".oauth-client-secret = "CHANGEME";
+          # Path to mercurial repositories on disk
+          "hg.sr.ht".repos = /var/lib/hg;
+          # Path to the srht mercurial extension
+          # (defaults to where the hgsrht code is)
+          # "hg.sr.ht".srhtext = null;
+          # .hg/store size (in MB) past which the nightly job generates clone bundles.
+          # "hg.sr.ht".clone_bundle_threshold = 50;
+          # Path to hg-ssh (if not in $PATH)
+          # "hg.sr.ht".hg_ssh = /path/to/hg-ssh;
+
+          # The authorized keys hook uses this to dispatch to various handlers
+          # The format is a program to exec into as the key, and the user to match as the
+          # value. When someone tries to log in as this user, this program is executed
+          # and is expected to omit an AuthorizedKeys file.
+          #
+          # Uncomment the relevant lines to enable the various sr.ht dispatchers.
+          "hg.sr.ht::dispatch"."/usr/bin/hgsrht-keys" = "hg:hg";
+
+          # URL lists.sr.ht is being served at (protocol://domain)
+          "lists.sr.ht".origin = "http://lists.sr.ht.local";
+          # Address and port to bind the debug server to
+          "lists.sr.ht".debug-host = "0.0.0.0";
+          "lists.sr.ht".debug-port = 5006;
+          # Configures the SQLAlchemy connection string for the database.
+          "lists.sr.ht".connection-string = "postgresql://postgres@localhost/lists.sr.ht";
+          # Set to "yes" to automatically run migrations on package upgrade.
+          # "lists.sr.ht".migrate-on-upgrade = "yes";
+          "lists.sr.ht".migrate-on-upgrade = cfg.migrateOnUpgrade;
+          # The redis connection used for the webhooks worker
+          "lists.sr.ht".webhooks = "redis://localhost:6379/1";
+          # The redis connection used for the Celery worker (configure this on both the
+          # master and workers)
+          "lists.sr.ht".redis = "redis://localhost:6379/0";
+          # The domain that incoming email should be sent to. Forward mail sent here to
+          # the LTMP socket.
+          "lists.sr.ht".posting-domain = "lists.sr.ht.local";
+          # lists.sr.ht's OAuth client ID and secret for meta.sr.ht
+          # Register your client at meta.example.org/oauth
+          "lists.sr.ht".oauth-client-id = null;
+          "lists.sr.ht".oauth-client-secret = null;
+          # Trusted upstream SMTP server generating Authentication-Results header fields
+          "lists.sr.ht".msgauth-server = "mail.sr.ht.local";
+          # If "no", prevents non-admins from creating new lists
+          "lists.sr.ht".allow-new-lists = "yes";
+
+          # Path for the lmtp daemon's unix socket. Direct incoming mail to this socket.
+          # Alternatively, specify IP:PORT and an SMTP server will be run instead.
+          "lists.sr.ht::worker".sock = /tmp/lists.sr.ht-lmtp.sock;
+          # The lmtp daemon will make the unix socket group-read/write for users in this
+          # group.
+          "lists.sr.ht::worker".sock-group = "postfix";
+          # Link to include in the rejection message where senders can get help
+          # correcting their email.
+          "lists.sr.ht::worker".reject-url = "https://man.sr.ht/lists.sr.ht/how-to-send.md";
+
+          # Redirects for migrating old mailing lists to new ones. This just sets up the
+          # redirect for incoming emails.
+          # "lists.sr.ht::redirects"."old-address" = "~example/new-name";
+
+          # URL man.sr.ht is being served at (protocol://domain)
+          "man.sr.ht".origin = "http://man.sr.ht.local";
+          # Address and port to bind the debug server to
+          "man.sr.ht".debug-host = "0.0.0.0";
+          "man.sr.ht".debug-port = 5004;
+          # Configures the SQLAlchemy connection string for the database.
+          "man.sr.ht".connection-string = "postgresql://postgres@localhost/man.sr.ht";
+          # Set to "yes" to automatically run migrations on package upgrade.
+          # "man.sr.ht".migrate-on-upgrade = "yes";
+          "man.sr.ht".migrate-on-upgrade = cfg.migrateOnUpgrade;
+          # Local account users can git push to over ssh
+          "man.sr.ht".git-user = "man:man";
+          # Path to git repositories on disk
+          "man.sr.ht".repo-path = /var/lib/man;
+          # man.sr.ht's OAuth client ID and secret for meta.sr.ht
+          # Register your client at meta.example.org/oauth
+          "man.sr.ht".oauth-client-id = "CHANGEME";
+          "man.sr.ht".oauth-client-secret = "CHANGEME";
+
+          # URL meta.sr.ht is being served at (protocol://domain)
+          "meta.sr.ht".origin = "http://meta.sr.ht.local";
+          # Address and port to bind the debug server to
+          "meta.sr.ht".debug-host = "0.0.0.0";
+          "meta.sr.ht".debug-port = 5000;
+          # Configures the SQLAlchemy connection string for the database.
+          "meta.sr.ht".connection-string = "postgresql://postgres@localhost/meta.sr.ht";
+          # Set to "yes" to automatically run migrations on package upgrade.
+          # "meta.sr.ht".migrate-on-upgrade = "yes";
+          "meta.sr.ht".migrate-on-upgrade = cfg.migrateOnUpgrade;
+          # If "yes", the user will be sent the stock sourcehut welcome emails after
+          # signup (requires cron to be configured properly). These are specific to the
+          # sr.ht instance so you probably want to patch these before enabling this.
+          "meta.sr.ht".welcome-emails = "no";
+
+          # If "no", public registration will not be permitted.
+          "meta.sr.ht::settings".registration = "no";
+          # Where to redirect new users upon registration
+          "meta.sr.ht::settings".onboarding-redirect = "http://example.org";
+          # How many invites each user is issued upon registration (only applicable if
+          # open registration is disabled)
+          "meta.sr.ht::settings".user-invites = 5;
+
+          # You can add aliases for the client IDs of commonly used OAuth clients here.
+          #
+          # Example:
+          # "meta.sr.ht::aliases"."git.sr.ht" = 12345;
+
+          # "yes" to enable the billing system
+          "meta.sr.ht::billing".enabled = "no";
+          # Get your keys at https://dashboard.stripe.com/account/apikeys
+          "meta.sr.ht::billing".stripe-public-key = null;
+          "meta.sr.ht::billing".stripe-secret-key = null;
+
+          # URL todo.sr.ht is being served at (protocol://domain)
+          "todo.sr.ht".origin = "http://todo.sr.ht.local";
+          # Address and port to bind the debug server to
+          "todo.sr.ht".debug-host = "0.0.0.0";
+          "todo.sr.ht".debug-port = 5003;
+          # Configures the SQLAlchemy connection string for the database.
+          "todo.sr.ht".connection-string = "postgresql://postgres@localhost/todo.sr.ht";
+          # Set to "yes" to automatically run migrations on package upgrade.
+          # "todo.sr.ht".migrate-on-upgrade = "yes";
+          "todo.sr.ht".migrate-on-upgrade = cfg.migrateOnUpgrade;
+          # todo.sr.ht's OAuth client ID and secret for meta.sr.ht
+          # Register your client at meta.example.org/oauth
+          "todo.sr.ht".oauth-client-id = "CHANGEME";
+          "todo.sr.ht".oauth-client-secret = "CHANGEME";
+          # Outgoing email for notifications generated by users
+          "todo.sr.ht".notify-from = "CHANGEME@example.org";
+          # The redis connection used for the webhooks worker
+          "todo.sr.ht".webhooks = "redis://localhost:6379/1";
+
+          # Path for the lmtp daemon's unix socket. Direct incoming mail to this socket.
+          # Alternatively, specify IP:PORT and an SMTP server will be run instead.
+          "todo.sr.ht::mail".sock = /tmp/todo.sr.ht-lmtp.sock;
+          # The lmtp daemon will make the unix socket group-read/write for users in this
+          # group.
+          "todo.sr.ht::mail".sock-group = "postfix";
+
+          "todo.sr.ht::mail".posting-domain = "example.org";
+        };
+      };
+
+      systemd = {
+        # Generate the $HOME directories for each service
+        tmpfiles.rules = map
+          (service: "d ${cfg.statePath}/${service}/home 0750 ${service} ${service} -")
+          cfg.services;
+
+        # Generate a basic template for each enabled service
+        # Polyfilled in the specific mkIf expression
+        services = let
+          serviceConfig = service: let
+            statePath = "${cfg.statePath}/${service}";
+            servicePythonModule = "${service}srht";
+            servicePythonDrv = pkgs.sourcehut."${servicePythonModule}";
+
+            setupDB = pkgs.writeScript "${servicePythonModule}-gen-db" ''
+              #! ${python}/bin/python
+              from ${servicePythonModule}.app import db
+              db.create()
+            '';
+          in with cfg."${servicePythonModule}"; {
+            environment.HOME = "${statePath}/home";
+            path = [ python config.services.postgresql.package ] ++ (with pkgs; [ git sudo ]);
+            serviceConfig = {
+              Type = "simple";
+              User = user;
+              Group = user;
+              Restart = "always";
+              WorkingDirectory = "${statePath}/home";
+              # NOTE: preStart only works as root - at least through nixops libvirtd
+              PermissionsStartOnly = true;
+            };
+
+            preStart = ''
+              if ! test -e ${statePath}/db; then
+                # Setup the initial database
+                sudo -u ${pgSuperUser} psql postgres -c "CREATE ROLE ${user} WITH LOGIN NOCREATEDB NOCREATEROLE"
+                sudo -u ${pgSuperUser} createdb --owner ${user} ${servicePythonModule}
+                sudo -u ${user} ${setupDB}
+
+                # Set the initial state of the database for future database upgrades
+                if test -e ${python}/bin/${servicePythonModule}-migrate; then
+                  # Run alembic stamp head once to tell alembic the schema is up-to-date
+                  sudo -u ${service} ${python}/bin/${servicePythonModule}-migrate stamp head
+                fi
+
+                printf "%s" "${servicePythonDrv.version}" > ${statePath}/db
+              fi
+
+              ${optionalString (cfg.migrateOnUpgrade == "yes") ''
+                if [ "$(cat ${statePath}/db)" != "${servicePythonDrv.version}" ]; then
+                  # Manage schema migrations using alembic
+                  sudo -u ${service} ${python}/bin/${servicePythonModule}-migrate -a upgrade head
+
+                  # Mark down current package version
+                  printf "%s" "${servicePythonDrv.version}" > ${statePath}/db
+                fi
+              ''}
+            '';
+          };
+        in builtins.listToAttrs (map
+          (service: nameValuePair "${service}srht" (serviceConfig service))
+          cfg.services);
+      };
+    })
+
+    # METASRHT
+    (let
+      mcfg = cfg.metasrht;
+      settings = cfg.settings."meta.sr.ht";
+      statePath = "${cfg.statePath}/metasrht";
+    in mkIf (cfg.enable && elem "meta" cfg.services) {
+      users = {
+        users = singleton {
+          name = mcfg.user;
+          group = mcfg.user;
+          description = "metasrht user";
+        };
+
+        groups = singleton {
+          name = mcfg.user;
+        };
+      };
+
+      services.cron.systemCronJobs = singleton "0 0 * * * ${python}/bin/metasrht-daily";
+
+      systemd.services = {
+        "meta.sr.ht" = {
+          after = [ "postgresql.service" "network.target" ];
+          requires = [ "postgresql.service" ];
+          wantedBy = [ "multi-user.target" ];
+
+          description = "meta.sr.ht website service";
+
+          # preStart = ''
+          #   # FIXME:
+          #   # The process is fairly simple: run srht-update-profile <service>, where
+          #   # <service> is e.g. "git.sr.ht", for each sourcehut service you run on
+          #   # your host.
+          #   # Update copy of each users' profile to the latest
+          #   # See https://lists.sr.ht/~sircmpwn/sr.ht-admins/<20190302181207.GA13778%40cirno.my.domain>
+          #   ${concatMapStringsSep "\n\n"
+          #     (service: ''
+          #       if ! test -e ${statePath}/${service}/webhook; then
+          #         # Update ${service}'s users' profile copy to the latest
+          #         ${python}/bin/srht-update-profile ${service}.sr.ht
+
+          #         touch ${statePath}/${service}/webhook
+          #       fi
+          #     '')
+          #     cfg.services}
+
+          #   # FIXME:
+          #   # Configure client(s) as "preauthorized"
+          #   ${concatMapStringsSep "\n\n"
+          #     (service: let
+          #       serviceConfig = cfg."${service}";
+          #     in ''
+          #       if ! test -e ${mecfg.statePath}/${service}/oauth || [ "$(cat ${mecfg.statePath}/${service}/oauth)" != "${serviceConfig.oauth.clientId}" ]; then
+          #         # Configure ${service}'s OAuth client as "preauthorized"
+          #         sudo -u ${pgSuperUser} psql ${mecfg.database.dbname} \
+          #           -c "UPDATE oauthclient SET preauthorized = true WHERE client_id = '${serviceConfig.oauth.clientId}'"
+
+          #         printf "%s" "${serviceConfig.oauth.clientId}" > ${mecfg.statePath}/${service}/oauth
+          #       fi
+          #     '')
+          #     (filter
+          #       (service: builtins.hasAttr "oauth" cfg."${service}" && cfg."${service}".oauth.clientId != "")
+          #       cfg.services)}
+          # '';
+
+          script = ''
+            gunicorn metasrht.app:app -b 127.0.0.1:5000
+          '';
+              # -b ${settings.address}:${toString settings.port}
+        };
+
+        "meta.sr.ht-webhooks" = {
+          after = [ "postgresql.service" "network.target" ];
+          requires = [ "postgresql.service" ];
+          wantedBy = [ "multi-user.target" ];
+
+          description = "meta.sr.ht webhooks service";
+          path = [ python ];
+          serviceConfig = {
+            Type = "simple";
+            User = mcfg.user;
+            Restart = "always";
+          };
+
+          script = ''
+            celery \
+              -A metasrht.webhooks worker \
+              --loglevel=info
+          '';
+        };
+      };
+    })
+  ];
+}
diff --git a/nixos/modules/services/misc/sourcehut/builds.nix b/nixos/modules/services/misc/sourcehut/builds.nix
deleted file mode 100644
index e5e077fa5ebe..000000000000
--- a/nixos/modules/services/misc/sourcehut/builds.nix
+++ /dev/null
@@ -1,169 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.sourcehut;
-  bcfg = cfg.builds;
-
-  rcfg = config.services.redis;
-  inherit (import ./helpers.nix { inherit lib; }) redisOpts;
-in {
-  options = {
-    services.sourcehut.builds = {
-      redis = mkOption {
-        type = types.submodule redisOpts;
-        default = { hostname = rcfg.bind; port = rcfg.port; dbnumber = 0; };
-        description = ''
-          The redis connection used for the Celery worker.
-        '';
-      };
-
-      worker.user = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = "runner";
-        description = ''
-          builds.sr.ht runner user.
-        '';
-      };
-
-      worker.name = mkOption {
-        type = types.str;
-        default = "runner.sr.ht.local";
-        description = ''
-          Name of this build runner.
-        '';
-      };
-
-      # TODO: This needs a better default...
-      # Instead of my random path...
-      worker.buildLogs = mkOption {
-        type = types.path;
-        default = "/var/srht/logs";
-        description = ''
-          Path to the build logs.
-        '';
-      };
-
-      worker.images = mkOption {
-        type = types.path;
-        default = "${bcfg.package}/lib/images";
-        description = ''
-          Path to the build images.
-        '';
-      };
-
-      worker.controlCommand = mkOption {
-        type = types.path;
-        default = "${bcfg.package}/lib/images/control";
-        description = ''
-          In production you should NOT put the build user in the docker group. Instead,
-          make a scratch user who is and write a sudoers or doas.conf file that allows
-          them to execute just the control command, then update this config option. For
-          example:
-
-          doas -u docker /var/lib/images/control
-
-          Assuming doas.conf looks something like this:
-
-          permit nopass builds as docker cmd /var/lib/images/control
-
-          For more information about the security model of builds.sr.ht, visit the wiki:
-
-          https://man.sr.ht/builds.sr.ht/installation.md#security-model
-        '';
-      };
-
-      worker.timeout = mkOption {
-        type = types.str;
-        default = "45m";
-        description = ''
-          Max build duration. See https://golang.org/pkg/time/#ParseDuration.
-        '';
-      };
-
-      worker.extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Extra configuration for builds.sr.ht::worker.
-        '';
-      };
-    };
-  };
-
-  config = mkMerge [
-    (mkIf bcfg.enable {
-      assertions =
-        [
-          { assertion = bcfg.enable -> bcfg.oauth.clientId != "" && bcfg.oauth.clientSecret != "";
-            message = "OAuth credentials needs to be configured for builds.sr.ht to implement the service"; }
-        ];
-
-      users = {
-        users = singleton {
-          name = bcfg.user;
-          group = bcfg.user;
-          description = "builds.sr.ht user";
-        };
-
-        groups = singleton {
-          name = bcfg.user;
-        };
-      };
-
-      systemd.services."builds.sr.ht" = {
-        after = [ "redis.service" "postgresql.service" "network.target" ];
-        requires = [ "redis.service" "postgresql.service" ];
-        wantedBy = [ "multi-user.target" ];
-
-        description = "builds.sr.ht website service";
-
-        script = ''
-          gunicorn buildsrht.app:app \
-            -b ${cfg.address}:${toString bcfg.port}
-        '';
-      };
-    })
-
-    (mkIf (bcfg.worker.user != null) {
-      users = {
-        users = singleton {
-          name = bcfg.worker.user;
-          group = bcfg.worker.user;
-          extraGroups = [ "kvm" "docker" ];
-          description = "builds.sr.ht runner user";
-        };
-
-        groups = singleton {
-          name = bcfg.worker.user;
-        };
-      };
-
-      virtualisation.docker.enable = true;
-
-      systemd = {
-        tmpfiles.rules = [ ];
-
-        services."builds.sr.ht-worker" = {
-          after = [ "docker.target" "network.target" ];
-          requires = [ "docker.service" ];
-          wantedBy = [ "multi-user.target" ];
-
-          description = "builds.sr.ht worker";
-          path = with pkgs; [ bcfg.package ];
-          serviceConfig = {
-            Type = "simple";
-            User = bcfg.worker.user;
-            Restart = "always";
-          };
-
-          script = ''
-            builds.sr.ht-worker
-          '';
-        };
-      };
-    })
-  ];
-}
diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
deleted file mode 100644
index b4e17c7b10fe..000000000000
--- a/nixos/modules/services/misc/sourcehut/default.nix
+++ /dev/null
@@ -1,489 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.sourcehut;
-
-  bcfg = cfg.builds;
-  dcfg = cfg.dispatch;
-  gcfg = cfg.git;
-  hcfg = cfg.hg;
-  lcfg = cfg.lists;
-  macfg = cfg.man;
-  mecfg = cfg.meta;
-  tcfg = cfg.todo;
-
-  inherit (import ./helpers.nix { inherit lib; }) oauthOpts databaseOpts;
-
-  baseSrHtServiceOpts = service: port: user: ({
-    enable = mkOption {
-      type = types.bool;
-      default = cfg.enable && elem service cfg.services;
-      description = ''
-        Whether or not to implement the sub service so that it actually functions.
-      '';
-    };
-
-    statePath = mkOption {
-      type = types.path;
-      default = "/var/sourcehut/${service}/state";
-      description = ''
-        ${service}.sr.ht state directory.
-      '';
-    };
-
-    package = mkOption {
-      type = types.package;
-      default = pkgs.sourcehut."${service}";
-      description = ''
-        The package for ${service}.sr.ht.
-      '';
-    };
-
-    domain = mkOption {
-      type = types.str;
-      default = "${service}.sr.ht.local";
-      description = ''
-        Domain ${service}.sr.ht is being served at.
-      '';
-    };
-
-    port = mkOption {
-      type = types.port;
-      default = port;
-      description = ''
-        Port to host ${service}.sr.ht on.
-      '';
-    };
-
-    user = mkOption {
-      type = types.str;
-      default = user;
-      description = ''
-        ${service}.sr.ht user.
-      '';
-    };
-
-    debug.host = mkOption {
-      type = types.str;
-      default = "0.0.0.0";
-      description = ''
-        Address to bind the debug server to.
-      '';
-    };
-
-    debug.port = mkOption {
-      type = types.port;
-      default = port;
-      description = ''
-        Port to bind the debug server to.
-      '';
-    };
-
-    database = mkOption {
-      type = types.submodule databaseOpts;
-      default = { dbname = "${service}.sr.ht"; };
-      description = ''
-        ${service}.sr.ht database configuration.
-      '';
-    };
-
-    extraConfig = mkOption {
-      type = types.lines;
-      default = "";
-      description = ''
-        Extra configuration for ${service}.sr.ht.
-      '';
-    };
-  } // (optionalAttrs (service != "hg") { # NOTE: hg currently doesn't support alembic
-    migrateOnUpgrade = mkOption {
-      type = types.enum [ "yes" "no" ];
-      default = "yes";
-      description = ''
-        Automatically run migrations on package upgrades.
-      '';
-    };
-  }) // (optionalAttrs (service != "meta") {
-    oauth = mkOption {
-      type = types.submodule oauthOpts;
-      default = {};
-      description = ''
-        OAuth client secret for ${service}.sr.ht from meta.sr.ht, register
-        your client at meta.example.org/oauth.
-      '';
-    };
-  }));
-
-  srhtSource = if (cfg.config != null)
-    then cfg.config
-    else (import ./generate-config.nix { inherit lib; }) cfg;
-
-  srhtConfig = if (cfg.configFile != null)
-    then cfg.configFile
-    else pkgs.writeText "config.ini" srhtSource;
-in {
-  imports =
-    [
-      ./builds.nix
-      ./dispatch.nix
-      ./git.nix
-      ./hg.nix
-      ./lists.nix
-      ./man.nix
-      ./meta.nix
-      ./todo.nix
-    ];
-
-  options = {
-    services.sourcehut = {
-      builds = baseSrHtServiceOpts "builds" 5002 "buildsrht";
-      dispatch = baseSrHtServiceOpts "dispatch" 5005 "dispatchsrht";
-      git = baseSrHtServiceOpts "git" 5001 "gitsrht";
-      hg = baseSrHtServiceOpts "hg" 5010 "hgsrht";
-      lists = baseSrHtServiceOpts "lists" 5006 "listssrht";
-      man = baseSrHtServiceOpts "man" 5004 "mansrht";
-      meta = baseSrHtServiceOpts "meta" 5000 "metasrht";
-      todo = baseSrHtServiceOpts "todo" 5003 "todosrht";
-
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        description = ''
-          Enable sourcehut - git hosting, continuous integration, mailing list, ticket tracking,
-          task dispatching, wiki and account management services.
-        '';
-      };
-
-      services = mkOption {
-        type = types.nonEmptyListOf (types.enum [ "builds" "dispatch" "git" "hg" "lists" "man" "meta" "todo" ]);
-        default = [ "builds" "dispatch" "git" "hg" "lists" "man" "meta" "todo" ];
-        description = ''
-          Services to enable on the sourcehut network.
-        '';
-      };
-
-      config = mkOption {
-        type = types.nullOr types.lines;
-        default = null;
-        description = ''
-          The configuration for the sourcehut network. This takes precedence over
-          NixOS configuration but is overrided by configFile.
-
-          Note: user and port will still need to be specified for each service if the defaults are
-          not followed.
-        '';
-      };
-
-      configFile = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        description = ''
-          The configuration file for the sourcehut network. This takes precedence
-          over any other way configuration is specified.
-
-          Note: user and port will still need to be specified for each service if the defaults are
-          not followed.
-        '';
-      };
-
-      python = mkOption {
-        type = types.package;
-        default = pkgs.sourcehut.python.withPackages (ps: (singleton ps.gunicorn)
-          ++ map
-            (service: ps."${cfg."${service}".package.pname}")
-            (lib.filter (service: cfg."${service}".enable) cfg.services));
-        description = ''
-          The python package to use. It should contain references to the buildsrht, dispatchsrht,
-          gitsrht, listssrht, mansrht, metasrht, and todosrht modules. Should also include the
-          gunicorn module.
-        '';
-      };
-
-      address = mkOption {
-        type = types.str;
-        default = "127.0.0.1";
-        description = ''
-          Where the sourcehut network should be hosted.
-        '';
-      };
-
-      site.name = mkOption {
-        type = types.str;
-        default = "sourcehut";
-        description = ''
-          The name of your network of sourcehut-based sites.
-        '';
-      };
-
-      site.info = mkOption {
-        type = types.str;
-        default = "https://sourcehut.org";
-        description = ''
-          The top-level info page for your site.
-        '';
-      };
-
-      # TODO: Make a better description
-      site.blurb = mkOption {
-        type = types.str;
-        default = "the hacker's forge";
-        description = ''
-          {{ site-name }}, {{ site-blurb }}
-        '';
-      };
-
-      owner.name = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          The site owner's name.
-        '';
-      };
-
-      owner.email = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          The site owner's email
-        '';
-      };
-
-      source = mkOption {
-        type = types.str;
-        default = "https://git.sr.ht/~sircmpwn/srht";
-        description = ''
-          The source code for your fork of sourcehut.
-        '';
-      };
-
-      secretKey = mkOption {
-        # TODO: Assertion, make it required?
-        type = types.nullOr types.str;
-        default = "CHANGEME";
-        description = ''
-          A secret key to encrypt session cookies with.
-        '';
-      };
-
-      extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Extra configuration for sourcehut.
-        '';
-      };
-
-      # @tomberek
-      # "server.protocol is very handy. Otherwise things like the login/register links are the wrong
-      # protocol (yes, the redirect works, but why constantly redirect if it’s not needed?). This
-      # has particular impact during OAuth flows. I was stuck for a while unable to finish the
-      # authorization of the todo service because the underlying /oauth/exchange route expects it’s
-      # POST calls to return a 200, rather than a 302. Perhaps there are some upstream changes that
-      # can be done to also mitigate this, but i like being able to specify it."
-      server.protocol = mkOption {
-        type = types.enum [ "http" "https" ];
-        default = "http";
-        description = ''
-        '';
-      };
-
-      mail.host = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          SMTP host.
-        '';
-      };
-
-      mail.port = mkOption {
-        type = types.either types.str types.port;
-        default = "";
-        description = ''
-          SMTP port.
-        '';
-      };
-
-      mail.user = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          SMTP user.
-        '';
-      };
-
-      mail.password = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          SMTP password.
-        '';
-      };
-
-      mail.from = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          SMTP from.
-        '';
-      };
-
-      mail.error.to = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          Application exceptions are emailed to this address.
-        '';
-      };
-
-      mail.error.from = mkOption {
-        type = types.str;
-        default = "";
-        # TODO: Wait what
-        description = ''
-          Application exceptions are emailed from this address.
-        '';
-      };
-
-      mail.pgp.privateKey = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          PGP private key.
-        '';
-      };
-
-      mail.pgp.publicKey = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          PGP public key
-        '';
-      };
-
-      mail.pgp.keyId = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          PGP key id.
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    assertions =
-      [
-        # NOTE: Assertions must be true, errors if false
-        # NOTE: These are false if services are hosted separately
-        # { assertion = cfg.enable -> elem "meta" cfg.services;
-        #   message = "The sourcehut network needs at least the meta service."; }
-
-        # { assertion = cfg.enable -> elem "dispatch" cfg.services -> elem "builds" cfg.services;
-        #   message = "The dispatch service depends on the builds service."; }
-
-        # # TODO: Implement
-        # { assertion = true;
-        #   message = "Sourcehut services can't be hosted on conflicting port."; }
-
-        # # NOTE: Not really...?
-        # { assertion = cfg.configFile == null && cfg.secretKey != null;
-        #   message = "The secret key needs to be specified."; }
-      ];
-
-    environment.etc."sr.ht/config.ini".source = srhtConfig;
-
-    services = {
-      # Cron daemon
-      cron.enable = true;
-      # Redis server
-      redis = {
-        enable = true;
-        port = 6379;
-        # TODO: localhost
-        bind = "127.0.0.1";
-        # TODO: More like 2?
-        databases = 8;
-      };
-      # Mail server
-      postfix.enable = true;
-      # PostgreSQL server
-      postgresql.enable = true;
-    };
-
-    systemd = {
-      # 0750 default dir
-      # 2770 /repos
-      # 0700 /uploads
-      tmpfiles.rules = let
-        implementedServices = lib.filter (service: cfg."${service}".enable) cfg.services;
-      in (map # Generate the $HOME directories for each subservice
-        (subService: with cfg."${subService}"; "d ${statePath}/home 0750 ${user} ${user} -")
-        implementedServices)
-      ++ (map # Generate the directories which will contain the directories for git, hg, and man
-        (subService: with cfg."${subService}".repos; "d ${path} 2770 ${user} ${user} -")
-        (lib.filter (subService: builtins.hasAttr "repos" cfg."${subService}") implementedServices));
-
-      services = let
-        baseServiceConfig = serviceConfig: {
-          path = with pkgs; [
-            git
-            sudo
-            cfg.python
-            config.services.postgresql.package
-          ];
-
-          environment = {
-            HOME = "${serviceConfig.statePath}/home";
-          };
-          serviceConfig = {
-            Type = "simple";
-            User = serviceConfig.user;
-            Group = serviceConfig.user;
-            Restart = "always";
-            WorkingDirectory = "${serviceConfig.statePath}/home";
-            # NOTE: preStart only works as root - at least through nixops libvirtd
-            PermissionsStartOnly = true;
-          };
-
-          preStart = let
-            pgSuperUser = config.services.postgresql.superUser;
-
-            setupDB = pkgs.writeScript "${serviceConfig.user}-gen-db" ''
-              #! ${cfg.python}/bin/python
-              from ${serviceConfig.user}.app import db
-              db.create()
-            '';
-          in ''
-            if ! test -e ${serviceConfig.statePath}/db; then
-              # Setup the initial database
-              sudo -u ${pgSuperUser} psql postgres -c "CREATE ROLE ${serviceConfig.user} WITH LOGIN NOCREATEDB NOCREATEROLE"
-              sudo -u ${pgSuperUser} createdb --owner ${serviceConfig.user} ${serviceConfig.database.dbname}
-              sudo -u ${serviceConfig.user} ${setupDB}
-
-              ${optionalString (builtins.hasAttr "migrateOnUpgrade" serviceConfig) ''
-                # Run alembic stamp head once to tell alembic the schema is up-to-date
-                sudo -u ${serviceConfig.user} ${cfg.python}/bin/${serviceConfig.package.pname}-migrate stamp head
-              ''}
-
-              # Mark down current package version
-              printf "%s" "${serviceConfig.package.version}" > ${serviceConfig.statePath}/db
-            fi
-
-            ${optionalString (builtins.hasAttr "migrateOnUpgrade" serviceConfig && serviceConfig.migrateOnUpgrade == "yes") ''
-              if [ "$(cat ${serviceConfig.statePath}/db)" != "${serviceConfig.package.version}" ]; then
-                # Manage schema migrations using alembic
-                sudo -u ${serviceConfig.user} ${cfg.python}/bin/${serviceConfig.package.pname}-migrate -a upgrade head
-
-                # Mark down current package version
-                printf "%s" "${serviceConfig.package.version}" > ${serviceConfig.statePath}/db
-              fi
-            ''}
-          '';
-        };
-      in builtins.listToAttrs (map
-        (service: nameValuePair "${service}.sr.ht" (baseServiceConfig cfg."${service}"))
-        (lib.filter (service: cfg."${service}".enable) cfg.services));
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/sourcehut/dispatch.nix b/nixos/modules/services/misc/sourcehut/dispatch.nix
deleted file mode 100644
index 845ba8c0ff88..000000000000
--- a/nixos/modules/services/misc/sourcehut/dispatch.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.sourcehut;
-  dcfg = cfg.dispatch;
-
-  inherit (import ./helpers.nix { inherit lib; }) oauthOpts;
-in {
-  options = {
-    services.sourcehut.dispatch = {
-      github.oauth = mkOption {
-        type = types.submodule oauthOpts;
-        default = {};
-        description = ''
-          Fill this in with a registered GitHub OAuth client id and secret to
-          enable GitHub integration.
-        '';
-      };
-
-      github.extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Extra configuration for dispatch.sr.ht::github.
-        '';
-      };
-    };
-  };
-
-  config = mkIf dcfg.enable {
-    assertions =
-      [
-        {
-          assertion = let
-            oauthCredentialsEmpty = config: config.oauth.clientId == "" && config.oauth.clientSecret == "";
-            oauthCredentialsFilled = config: config.oauth.clientId != "" && config.oauth.clientSecret != "";
-          in (oauthCredentialsEmpty dcfg || oauthCredentialsFilled dcfg) &&
-             (oauthCredentialsEmpty dcfg.github || oauthCredentialsFilled dcfg.github);
-          message = "A client id needs to be paired with a client secret.";
-        }
-      ];
-
-    users = {
-      users = [
-        { name = dcfg.user;
-          group = dcfg.user;
-          description = "dispatch.sr.ht user"; } ];
-
-      groups = [
-        { name = dcfg.user; } ];
-    };
-
-    systemd.services = {
-      "dispatch.sr.ht" = {
-        after = [ "postgresql.service" "network.target" ];
-        requires = [ "postgresql.service" ];
-        wantedBy = [ "multi-user.target" ];
-
-        description = "dispatch.sr.ht website service";
-
-        script = ''
-          gunicorn dispatchsrht.app:app \
-            -b ${cfg.address}:${toString dcfg.port}
-        '';
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/sourcehut/generate-config.nix b/nixos/modules/services/misc/sourcehut/generate-config.nix
deleted file mode 100644
index 9159faea3818..000000000000
--- a/nixos/modules/services/misc/sourcehut/generate-config.nix
+++ /dev/null
@@ -1,175 +0,0 @@
-{ lib }:
-
-with lib;
-
-cfg: let
-  bcfg = cfg.builds;
-  dcfg = cfg.dispatch;
-  gcfg = cfg.git;
-  hcfg = cfg.hg;
-  lcfg = cfg.lists;
-  macfg = cfg.man;
-  mecfg = cfg.meta;
-  tcfg = cfg.todo;
-
-  hasBuilds = elem "builds" cfg.services;
-  hasDispatch = elem "dispatch" cfg.services;
-  hasGit = elem "git" cfg.services;
-  hasHg = elem "hg" cfg.services;
-  hasLists = elem "lists" cfg.services;
-  hasMan = elem "man" cfg.services;
-  hasMeta = elem "meta" cfg.services;
-  hasTodo = elem "todo" cfg.services;
-
-  inherit (import ./helpers.nix { inherit lib; }) generateRedisURL generateConnectionString;
-
-  generateBaseServiceConfig = serviceConfig: ''
-    origin=${cfg.server.protocol}://${serviceConfig.domain}
-    debug-host=${serviceConfig.debug.host}
-    debug-port=${toString serviceConfig.debug.port}
-    connection-string=${generateConnectionString serviceConfig.database}
-    ${optionalString (builtins.hasAttr "migrateOnUpgrade" serviceConfig) ''
-      migrate-on-upgrade=${serviceConfig.migrateOnUpgrade}
-    ''}
-
-    ${optionalString (builtins.hasAttr "oauth" serviceConfig) ''
-      oauth-client-id=${toString serviceConfig.oauth.clientId}
-      oauth-client-secret=${serviceConfig.oauth.clientSecret}
-    ''}
-
-    ${serviceConfig.extraConfig}
-  '';
-in ''
-  [sr.ht]
-  site-name=${cfg.site.name}
-  site-info=${cfg.site.info}
-  site-blurb=${cfg.site.blurb}
-  owner-name=${cfg.owner.name}
-  owner-email=${cfg.owner.email}
-  source-url=${cfg.source}
-  secret-key=${cfg.secretKey}
-
-  ${cfg.extraConfig}
-
-  [mail]
-  smtp-host=${cfg.mail.host}
-  smtp-port=${toString cfg.mail.port}
-  smtp-user=${cfg.mail.user}
-  smtp-password=${cfg.mail.password}
-  smtp-from=${cfg.mail.from}
-
-  error-to=${cfg.mail.error.to}
-  error-from=${cfg.mail.error.from}
-
-  pgp-privkey=${cfg.mail.pgp.privateKey}
-  pgp-pubkey=${cfg.mail.pgp.publicKey}
-  pgp-key-id=${cfg.mail.pgp.keyId}
-
-  ${optionalString hasBuilds ''
-    [builds.sr.ht]
-    ${generateBaseServiceConfig bcfg}
-
-    redis=${generateRedisURL bcfg.redis}
-
-    ${optionalString (bcfg.worker.user != null) ''
-      [builds.sr.ht::worker]
-      runner=${bcfg.worker.name}
-      buildlogs=${bcfg.worker.buildLogs}
-      images=${bcfg.worker.images}
-      controlcmd=${bcfg.worker.controlCommand}
-      timeout=${bcfg.worker.timeout}
-
-      ${bcfg.worker.extraConfig}
-    ''}
-  ''}
-
-  ${optionalString hasDispatch ''
-    [dispatch.sr.ht]
-    ${generateBaseServiceConfig dcfg}
-
-    [dispatch.sr.ht::github]
-    oauth-client-id=${toString dcfg.github.oauth.clientId}
-    oauth-client-secret=${dcfg.github.oauth.clientSecret}
-
-    ${dcfg.github.extraConfig}
-  ''}
-
-  ${optionalString hasGit ''
-    [git.sr.ht]
-    ${generateBaseServiceConfig gcfg}
-
-    shell=${gcfg.shell}
-    post-update-script=${gcfg.postUpdateScript}
-    redis=${generateRedisURL gcfg.redis}
-    repos=${gcfg.repos.path}
-
-    [git.sr.ht::dispatch]
-    ${concatStringsSep "\n" gcfg.dispatch}
-  ''}
-
-  ${optionalString hasHg ''
-    [hg.sr.ht]
-    ${generateBaseServiceConfig hcfg}
-
-    changegroup-script=${hcfg.changeGroupScript}
-    post-update-script=${hcfg.postUpdateScript}
-    repos=${hcfg.repos.path}
-
-    [hg.sr.ht::dispatch]
-    ${concatStringsSep "\n" hcfg.dispatch}
-  ''}
-
-  ${optionalString hasLists ''
-    [lists.sr.ht]
-    ${generateBaseServiceConfig lcfg}
-
-    redis=${generateRedisURL lcfg.redis}
-    posting-domain=${lcfg.postingDomain}
-
-    [lists.sr.ht::worker]
-    sock=${lcfg.worker.socket.path}
-    sock-group=${lcfg.worker.socket.group}
-    permit-mimetypes=${concatStringsSep "," lcfg.worker.mimeTypes.permit}
-    reject-mimetypes=${concatStringsSep "," lcfg.worker.mimeTypes.reject}
-    reject-url=${lcfg.worker.rejectUrl}
-
-    ${lcfg.worker.extraConfig}
-  ''}
-
-  ${optionalString hasMan ''
-    [man.sr.ht]
-    ${generateBaseServiceConfig macfg}
-
-    git-user=${macfg.repos.user}:${macfg.repos.user}
-    repo-path=${macfg.repos.path}
-  ''}
-
-  ${optionalString hasMeta ''
-    [meta.sr.ht]
-    ${generateBaseServiceConfig mecfg}
-
-    [meta.sr.ht::settings]
-    registration=${mecfg.settings.registration}
-    onboarding-redirect=${mecfg.settings.onboardingRedirect}
-    user-invites=${toString mecfg.settings.userInvites}
-
-    ${mecfg.settings.extraConfig}
-
-    [meta.sr.ht::aliases]
-    ${concatMapStringsSep "\n" (attr: "${attr}=${toString mecfg.aliases."${attr}"}") (builtins.attrNames mecfg.aliases)}
-
-    [meta.sr.ht::billing]
-    enabled=${mecfg.billing.enable}
-    stripe-public-key=${mecfg.billing.stripePubKey}
-    stripe-secret-key=${mecfg.billing.stripeSecretKey}
-
-    ${mecfg.billing.extraConfig}
-  ''}
-
-  ${optionalString hasTodo ''
-    [todo.sr.ht]
-    ${generateBaseServiceConfig tcfg}
-
-    notify-from=${tcfg.notifyFrom}
-  ''}
-''
diff --git a/nixos/modules/services/misc/sourcehut/git.nix b/nixos/modules/services/misc/sourcehut/git.nix
deleted file mode 100644
index 5f71ebf59b34..000000000000
--- a/nixos/modules/services/misc/sourcehut/git.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.sourcehut;
-  gcfg = cfg.git;
-  macfg = cfg.man;
-
-  rcfg = config.services.redis;
-  inherit (import ./helpers.nix { inherit lib; }) repoOpts redisOpts;
-in {
-  options = {
-    services.sourcehut.git = {
-      redis = mkOption {
-        type = types.submodule redisOpts;
-        default = { hostname = rcfg.bind; port = rcfg.port; dbnumber = 1; };
-        description = ''
-          The redis connection used for the Celery worker.
-        '';
-      };
-
-      # TODO: Undocumented...
-      # NOTE: It looks like it automatically fetches the correct path already? But testing...
-      shell = mkOption {
-        type = types.path;
-        default = "${gcfg.package}/bin/gitsrht-shell";
-        description = ''
-          ???
-        '';
-      };
-
-      postUpdateScript = mkOption {
-        type = types.path;
-        default = "${gcfg.package}/bin/gitsrht-update-hook";
-        description = ''
-          A post-update script which is installed in every git repo.
-        '';
-      };
-
-      repos = mkOption {
-        type = types.submodule repoOpts;
-        default = { path = "/var/lib/git"; user = "git"; };
-        description = ''
-          Configuration for git repositories on disk.
-        '';
-      };
-
-      dispatch = mkOption {
-        type = types.listOf types.str;
-        default = singleton "${gcfg.package}/bin/gitsrht-keys=${gcfg.repos.user}:${gcfg.repos.user}";
-        example = [
-          "${gcfg.package}/bin/gitsrht-keys=${gcfg.repos.user}:${gcfg.repos.user}"
-          "${macfg.package}/bin/mansrht-keys=${macfg.repos.user}:${macfg.repos.user}"
-        ];
-        description = ''
-          The authorized keys hook uses this to dispatch to various handlers
-          The format is a program to exec into as the key, and the user to match as the
-          value. When someone tries to log in as this user, this program is executed
-          and is expected to omit an AuthorizedKeys file.
-        '';
-      };
-    };
-  };
-
-  config = mkIf gcfg.enable {
-    # sshd refuses to run with `Unsafe AuthorizedKeysCommand ... bad ownership or modes for directory /nix/store`
-    environment.etc."ssh/authorized_keys_command_gitsrht_dispatch" = {
-      mode = "0755";
-      text = ''
-        #! ${pkgs.stdenv.shell}
-        exec ${gcfg.package}/bin/gitsrht-dispatch $@
-      '';
-    };
-
-    users = {
-      users = [
-        { name = gcfg.user;
-          group = gcfg.user;
-          extraGroups = singleton gcfg.repos.user;
-          home = "${gcfg.statePath}/home";
-          description = "git.sr.ht user"; }
-        { name = gcfg.repos.user;
-          group = gcfg.repos.user;
-          home = "${gcfg.statePath}/home";
-          description = "git.sr.ht git user"; } ];
-
-      groups = [
-        { name = gcfg.user; }
-        { name = gcfg.repos.user; } ];
-    };
-
-    services = {
-      cron.systemCronJobs = singleton "*/20 * * * * ${cfg.python}/bin/gitsrht-periodic";
-      fcgiwrap.enable = true;
-
-      openssh.extraConfig = ''
-        AuthorizedKeysCommand /etc/ssh/authorized_keys_command_gitsrht_dispatch "%u" "%h" "%t" "%k"
-        AuthorizedKeysCommandUser root
-      '';
-    };
-
-    systemd.services."git.sr.ht" = {
-      after = [ "redis.service" "postgresql.service" "network.target" ];
-      requires = [ "redis.service" "postgresql.service" ];
-      wantedBy = [ "multi-user.target" ];
-
-      description = "git.sr.ht website service";
-
-      script = ''
-        gunicorn gitsrht.app:app \
-          -b ${cfg.address}:${toString gcfg.port}
-      '';
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/sourcehut/helpers.nix b/nixos/modules/services/misc/sourcehut/helpers.nix
deleted file mode 100644
index 1d89839d6c54..000000000000
--- a/nixos/modules/services/misc/sourcehut/helpers.nix
+++ /dev/null
@@ -1,164 +0,0 @@
-{ lib }:
-
-with lib;
-
-{
-  ### OAuth
-  oauthOpts = { ... }: {
-    options = {
-      clientId = mkOption {
-        type = types.either types.int types.str;
-        default = "";
-        description = ''
-          OAuth client ID.
-        '';
-      };
-
-      clientSecret = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          OAuth client secret.
-        '';
-      };
-    };
-  };
-
-  ### Repository
-  repoOpts = { ... }: {
-    options = {
-      path = mkOption {
-        type = types.nullOr types.path;
-        default = null;
-        description = ''
-          Path to the repositories on disk.
-        '';
-      };
-
-      user = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-          Owner of the root folder containing the repositories on disk.
-        '';
-      };
-    };
-  };
-
-  ### PostgreSQL
-  # dialect+driver://username:password@host:port/database
-  # postgresql://[user[:password]@][netloc][:port][/dbname][?param1=value1&...]
-  generateConnectionString = cfg: let
-    driver = optionalString (cfg.driver != null) "+${cfg.driver}";
-    password = optionalString (cfg.password != null) ":${cfg.password}";
-    credentials = optionalString (cfg.user != null) "${cfg.user}${password}@";
-    host = optionalString (cfg.host != null) cfg.host;
-    port = optionalString (cfg.port != null) ":${toString cfg.port}";
-    database = optionalString (cfg.dbname != null) "/${cfg.dbname}";
-
-    params = optionalString (cfg.params != null) "?${concatMapStringsSep "&"
-      (attr: "${attr}=${toString cfg.params."${attr}"}")
-      cfg.params}";
-  in "postgresql${driver}://${credentials}${host}${port}${database}${params}";
-
-  databaseOpts = { ... }: {
-    options = {
-      driver = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        example = "psycopg2";
-        description = ''
-          The name of the DBAPI to be used to connect to the database using all lowercase letters.
-        '';
-      };
-
-      # Self explanatory?
-      user = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = "";
-      };
-
-      # Self explanatory?
-      password = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = "";
-      };
-
-      host = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-          The fully qualified domain name of a network host, or its IP address
-          as a set of four decimal digit groups separated by ".".
-        '';
-      };
-
-      port = mkOption {
-        type = types.nullOr types.port;
-        default = null;
-        description = ''
-          The port number to connect to.
-        '';
-      };
-
-      dbname = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-          The name of the database to connect to.
-        '';
-      };
-
-      params = mkOption {
-        type = types.nullOr (types.attrsOf (types.either types.int types.str));
-        default = null;
-        description = ''
-          Extra parameters to pass to the connection string.
-        '';
-      };
-    };
-  };
-
-  ### Redis
-  # redis://:password@hostname:port/db_number
-  generateRedisURL = cfg: let
-    password = optionalString (cfg.password != null) ":${cfg.password}@";
-    hostname = optionalString (cfg.hostname != null) cfg.hostname;
-    port = optionalString (cfg.port != null) ":${toString cfg.port}";
-    dbnumber = optionalString (cfg.dbnumber != null) (toString cfg.dbnumber);
-  in "redis://${password}${hostname}${port}/${dbnumber}";
-
-  redisOpts = { ... }: {
-    options = {
-      password = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-        '';
-      };
-
-      hostname = mkOption {
-        type = types.nullOr types.str;
-        default = null;
-        description = ''
-        '';
-      };
-
-      port = mkOption {
-        type = types.nullOr types.port;
-        default = null;
-        description = ''
-        '';
-      };
-
-      dbnumber = mkOption {
-        type = types.nullOr types.int;
-        default = null;
-        description = ''
-        '';
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/sourcehut/hg.nix b/nixos/modules/services/misc/sourcehut/hg.nix
deleted file mode 100644
index 9cceb7c0f56b..000000000000
--- a/nixos/modules/services/misc/sourcehut/hg.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.sourcehut;
-  hcfg = cfg.hg;
-
-  inherit (import ./helpers.nix { inherit lib; }) repoOpts;
-in {
-  options = {
-    services.sourcehut.hg = {
-      # TODO: Undocumented configuration option that is needed
-      changeGroupScript = mkOption {
-        type = types.path;
-        default = "${hcfg.package}/bin/hgsrht-hook-changegroup";
-        description = ''
-          ???
-        '';
-      };
-
-      postUpdateScript = mkOption {
-        type = types.path;
-        default = "${hcfg.package}/bin/hgsrht-update-hook";
-        description = ''
-          A post-update script which is installed in every mercurial repo.
-        '';
-      };
-
-      repos = mkOption {
-        type = types.submodule repoOpts;
-        default = { path = "/var/lib/hg"; user = "hg"; };
-        description = ''
-          Configuration for mercurial repositories on disk.
-        '';
-      };
-
-      dispatch = mkOption {
-        type = types.listOf types.str;
-        default = singleton "${hcfg.package}/bin/hgsrht-keys=${hcfg.repos.user}:${hcfg.repos.user}";
-        description = ''
-          The authorized keys hook uses this to dispatch to various handlers
-          The format is a program to exec into as the key, and the user to match as the
-          value. When someone tries to log in as this user, this program is executed
-          and is expected to omit an AuthorizedKeys file.
-        '';
-      };
-    };
-  };
-
-  config = mkIf hcfg.enable {
-    users = {
-      users = [
-        { name = hcfg.user;
-          group = hcfg.user;
-          home = "${hcfg.statePath}/home";
-          description = "hg.sr.ht user"; }
-        { name = hcfg.repos.user;
-          group = hcfg.repos.user;
-          home = "${hcfg.statePath}/home";
-          description = "hg.sr.ht hg user"; } ];
-
-      groups = [
-        { name = hcfg.user; }
-        { name = hcfg.repos.user; } ];
-    };
-
-    services.cron.systemCronJobs = singleton "*/20 * * * * ${cfg.python}/bin/hgsrht-periodic";
-
-    systemd.services."hg.sr.ht" = {
-      # TODO: Uses postgresql...
-      after = [ "postgresql.service" "redis.service" "network.target" ];
-      requires = [ "postgresql.service" "redis.service" ];
-      wantedBy = [ "multi-user.target" ];
-
-      description = "hg.sr.ht website service";
-
-      script = ''
-        gunicorn hgsrht.app:app \
-          -b ${cfg.address}:${toString hcfg.port}
-      '';
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/sourcehut/lists.nix b/nixos/modules/services/misc/sourcehut/lists.nix
deleted file mode 100644
index 4f25bdc5e5dd..000000000000
--- a/nixos/modules/services/misc/sourcehut/lists.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.sourcehut;
-  lcfg = cfg.lists;
-
-  rcfg = config.services.redis;
-  inherit (import ./helpers.nix { inherit lib; }) redisOpts;
-in {
-  options = {
-    services.sourcehut.lists = {
-      redis = mkOption {
-        type = types.submodule redisOpts;
-        default = { hostname = rcfg.bind; port = rcfg.port; dbnumber = 0; };
-        description = ''
-          The redis connection used for the Celery worker.
-        '';
-      };
-
-      postingDomain = mkOption {
-        type = types.str;
-        default = "lists.sr.ht.local";
-        description = ''
-          The domain that incoming email should be sent to. Forward mail sent here to
-          the LTMP socket.
-        '';
-      };
-
-      worker.socket.path = mkOption {
-        type = types.path;
-        default = "/tmp/lists.sr.ht-lmtp.sock";
-        description = ''
-          Path for the lmtp daemon's unix socket. Direct incoming mail to this socket.
-        '';
-      };
-
-      worker.socket.group = mkOption {
-        type = types.str;
-        default = "postfix";
-        description = ''
-          The lmtp daemon will make the unix socket group-read/write for users in this
-          group.
-        '';
-      };
-
-      worker.mimeTypes.permit = mkOption {
-        type = types.listOf types.str;
-        default = [ "text/*" "application/pgp-signature" "application/pgp-keys" ];
-        description = ''
-          List of Content-Types to permit. Messages with Content-Types
-          not included in this list are rejected. Multipart messages are always
-          supported, and each part is checked against this list.
-
-          Uses fnmatch for wildcard expansion.
-        '';
-      };
-
-      worker.mimeTypes.reject = mkOption {
-        type = types.listOf types.str;
-        default = [ "text/html" ];
-        description = ''
-          List of Content-Types to reject. Messages with Content-Types
-          included in this list are rejected. Multipart messages are always supported,
-          and each part is checked against this list.
-
-          Uses fnmatch for wildcard expansion.
-        '';
-      };
-
-      worker.rejectUrl = mkOption {
-        type = types.str;
-        default = "https://man.sr.ht/lists.sr.ht/how-to-send.md";
-        description = ''
-          Link to include in the rejection message where senders can get help
-          correcting their email.
-        '';
-      };
-
-      worker.extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Extra configuration for lists.sr.ht::worker.
-        '';
-      };
-    };
-  };
-
-  config = mkIf lcfg.enable {
-    users = {
-      users = [
-        { name = lcfg.user;
-          group = lcfg.user;
-          description = "lists.sr.ht user"; } ];
-
-      groups = [
-        { name = lcfg.user; } ];
-    };
-
-    systemd.services = {
-      "lists.sr.ht" = {
-        after = [ "redis.service" "postgresql.service" "network.target" ];
-        requires = [ "redis.service" "postgresql.service" ];
-        wantedBy = [ "multi-user.target" ];
-
-        description = "lists.sr.ht website service";
-
-        script = ''
-          gunicorn listssrht.app:app \
-            -b ${cfg.address}:${toString lcfg.port}
-        '';
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/sourcehut/man.nix b/nixos/modules/services/misc/sourcehut/man.nix
deleted file mode 100644
index c365ef8445bf..000000000000
--- a/nixos/modules/services/misc/sourcehut/man.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.sourcehut;
-  macfg = cfg.man;
-
-  inherit (import ./helpers.nix { inherit lib; }) repoOpts;
-in {
-  options = {
-    services.sourcehut.man = {
-      repos = mkOption {
-        type = types.submodule repoOpts;
-        default = { path = "/var/lib/man"; user = "man"; };
-        description = ''
-          Configuration for git repositories on disk.
-        '';
-      };
-    };
-  };
-
-  config = mkIf macfg.enable {
-    users = {
-      users = [
-        { name = macfg.user;
-          group = macfg.user;
-          home = "${macfg.statePath}/home";
-          description = "man.sr.ht user"; }
-        { name = macfg.repos.user;
-          group = macfg.repos.user;
-          home = "${macfg.statePath}/home";
-          description = "man.sr.ht man user"; } ];
-
-      groups = [
-        { name = macfg.user; }
-        { name = macfg.repos.user; } ];
-    };
-
-    systemd.services = {
-      "man.sr.ht" = {
-        after = [ "postgresql.service" "network.target" ];
-        requires = [ "postgresql.service" ];
-        wantedBy = [ "multi-user.target" ];
-
-        description = "man.sr.ht website service";
-
-        script = ''
-          gunicorn mansrht.app:app \
-            -b ${cfg.address}:${toString macfg.port}
-        '';
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/sourcehut/meta.nix b/nixos/modules/services/misc/sourcehut/meta.nix
deleted file mode 100644
index 7a2749dbaa18..000000000000
--- a/nixos/modules/services/misc/sourcehut/meta.nix
+++ /dev/null
@@ -1,168 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.sourcehut;
-  mecfg = cfg.meta;
-in {
-  options = {
-    services.sourcehut.meta = {
-      settings.registration = mkOption {
-        type = types.enum [ "yes" "no" ];
-        default = "no";
-        description = ''
-          Whether or not to allow public registration.
-        '';
-      };
-
-      settings.onboardingRedirect = mkOption {
-        type = types.str;
-        default = "http://example.org";
-        description = ''
-          Where to redirect new users upon registration.
-        '';
-      };
-
-      settings.userInvites = mkOption {
-        type = types.int;
-        default = 5;
-        description = ''
-          How many invites each user is issued upon registration, only
-          applicable if open registration is disabled.
-        '';
-      };
-
-      settings.extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Extra configuration for meta.sr.ht::settings.
-        '';
-      };
-
-      aliases = mkOption {
-        type = types.attrsOf (types.either types.int types.str);
-        default = {};
-        example = { "git.sr.ht" = 12345; };
-        description = ''
-          Aliases for the client IDs of commonly used OAuth clients here.
-        '';
-      };
-
-      billing.enable = mkOption {
-        type = types.enum [ "yes" "no" ];
-        default = "no";
-        description = ''
-          Whether or not to enable the billing system.
-        '';
-      };
-
-      billing.stripePubKey = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          Public key from stripe, https://dashboard.stripe.com/account/apikeys.
-        '';
-      };
-
-      billing.stripeSecretKey = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          Private key from stripe, https://dashboard.stripe.com/account/apikeys.
-        '';
-      };
-
-      billing.extraConfig = mkOption {
-        type = types.lines;
-        default = "";
-        description = ''
-          Extra configuration for meta.sr.ht::billing.
-        '';
-      };
-    };
-  };
-
-  config = mkIf mecfg.enable {
-    users = {
-      users = [
-        { name = mecfg.user;
-          group = mecfg.user;
-          description = "meta.sr.ht user"; } ];
-
-      groups = [
-        { name = mecfg.user; } ];
-    };
-
-    services.cron.systemCronJobs = singleton "0 0 * * * ${cfg.python}/bin/metasrht-daily";
-
-    systemd.services = {
-      "meta.sr.ht" = {
-        after = [ "postgresql.service" "network.target" ];
-        requires = [ "postgresql.service" ];
-        wantedBy = [ "multi-user.target" ];
-
-        description = "meta.sr.ht website service";
-
-        preStart = ''
-          # Update copy of each users' profile to the latest
-          # See https://lists.sr.ht/~sircmpwn/sr.ht-admins/<20190302181207.GA13778%40cirno.my.domain>
-          ${concatMapStringsSep "\n\n"
-            (service: ''
-              if ! test -e ${mecfg.statePath}/${service}/webhook; then
-                # Update ${service}'s users' profile copy to the latest
-                ${cfg.python}/bin/srht-update-profile ${service}.sr.ht
-
-                touch ${mecfg.statePath}/${service}/webhook
-              fi
-            '')
-            cfg.services}
-
-          # Configure client(s) as "preauthorized"
-          ${concatMapStringsSep "\n\n"
-            (service: let
-              serviceConfig = cfg."${service}";
-              pgSuperUser = config.services.postgresql.superUser;
-            in ''
-              if ! test -e ${mecfg.statePath}/${service}/oauth || [ "$(cat ${mecfg.statePath}/${service}/oauth)" != "${serviceConfig.oauth.clientId}" ]; then
-                # Configure ${service}'s OAuth client as "preauthorized"
-                sudo -u ${pgSuperUser} psql ${mecfg.database.dbname} \
-                  -c "UPDATE oauthclient SET preauthorized = true WHERE client_id = '${serviceConfig.oauth.clientId}'"
-
-                printf "%s" "${serviceConfig.oauth.clientId}" > ${mecfg.statePath}/${service}/oauth
-              fi
-            '')
-            (filter
-              (service: builtins.hasAttr "oauth" cfg."${service}" && cfg."${service}".oauth.clientId != "")
-              cfg.services)}
-        '';
-
-        script = ''
-          gunicorn metasrht.app:app \
-            -b ${cfg.address}:${toString mecfg.port}
-        '';
-      };
-
-      "meta.sr.ht-webhooks" = {
-        after = [ "postgresql.service" "network.target" ];
-        requires = [ "postgresql.service" ];
-        wantedBy = [ "multi-user.target" ];
-
-        description = "meta.sr.ht webhooks service";
-        path = singleton cfg.python;
-        serviceConfig = {
-          Type = "simple";
-          User = mecfg.user;
-          Restart = "always";
-        };
-
-        script = ''
-          celery \
-            -A metasrht.webhooks worker \
-            --loglevel=info
-        '';
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/misc/sourcehut/todo.nix b/nixos/modules/services/misc/sourcehut/todo.nix
deleted file mode 100644
index e809ca0c468a..000000000000
--- a/nixos/modules/services/misc/sourcehut/todo.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ config, lib, pkgs, ... }:
-
-with lib;
-
-let
-  cfg = config.services.sourcehut;
-  tcfg = cfg.todo;
-in {
-  options = {
-    services.sourcehut.todo = {
-      notifyFrom = mkOption {
-        type = types.str;
-        default = "";
-        description = ''
-          Outgoing email for notifications generated by users.
-        '';
-      };
-    };
-  };
-
-  config = mkIf tcfg.enable {
-    users = {
-      users = [
-        { name = tcfg.user;
-          group = tcfg.user;
-          description = "todo.sr.ht user"; } ];
-
-      groups = [
-        { name = tcfg.user; } ];
-    };
-
-    systemd.services = {
-      "todo.sr.ht" = {
-        after = [ "postgresql.service" "network.target" ];
-        requires = [ "postgresql.service" ];
-        wantedBy = [ "multi-user.target" ];
-
-        description = "todo.sr.ht website service";
-
-        script = ''
-          gunicorn todosrht.app:app \
-            -b ${cfg.address}:${toString tcfg.port}
-        '';
-      };
-    };
-  };
-}
