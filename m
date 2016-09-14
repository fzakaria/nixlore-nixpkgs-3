From: "Matthew O'Gorman" <mog@rldn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] huginn: init at 2016-09-14
Date: Wed, 14 Sep 2016 16:39:31 +0000
Message-ID: <18590.patch.5c5c952f7fd9@nixpkgs.nixlore.dev>
In-Reply-To: <18590@nixpkgs.nixlore.dev>
References: <18590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18590/commits/5c5c952f7fd9da8df8dedb8e616c29a9706063e5
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/ids.nix                  |    2 +
 nixos/modules/module-list.nix               |    1 +
 nixos/modules/services/misc/huginn.nix      |  728 ++++++++
 nixos/modules/services/misc/huginn.xml      |  102 +
 pkgs/applications/misc/huginn/Gemfile       |  169 ++
 pkgs/applications/misc/huginn/Gemfile.lock  |  696 +++++++
 pkgs/applications/misc/huginn/default.nix   |   63 +
 pkgs/applications/misc/huginn/gemset.nix    | 1840 +++++++++++++++++++
 pkgs/applications/misc/huginn/logfile.patch |   25 +
 pkgs/applications/misc/huginn/tmpfile.patch |   25 +
 pkgs/top-level/all-packages.nix             |    4 +
 11 files changed, 3655 insertions(+)
 create mode 100644 nixos/modules/services/misc/huginn.nix
 create mode 100644 nixos/modules/services/misc/huginn.xml
 create mode 100644 pkgs/applications/misc/huginn/Gemfile
 create mode 100644 pkgs/applications/misc/huginn/Gemfile.lock
 create mode 100644 pkgs/applications/misc/huginn/default.nix
 create mode 100644 pkgs/applications/misc/huginn/gemset.nix
 create mode 100644 pkgs/applications/misc/huginn/logfile.patch
 create mode 100644 pkgs/applications/misc/huginn/tmpfile.patch

diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
index 13a7323e858e..434ce4700ff7 100644
--- a/nixos/modules/misc/ids.nix
+++ b/nixos/modules/misc/ids.nix
@@ -275,6 +275,7 @@
       mattermost = 254;
       prometheus = 255;
       telegraf = 256;
+      huginn = 257;
 
       # When adding a uid, make sure it doesn't match an existing gid. And don't use uids above 399!
 
@@ -520,6 +521,7 @@
       mattermost = 254;
       prometheus = 255;
       #telegraf = 256; # unused
+      huginn = 257;
 
       # When adding a gid, make sure it doesn't match an existing
       # uid. Users and groups with the same name should have equal
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7064dcd968ae..7d7a928fb3fc 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -239,6 +239,7 @@
   ./services/misc/gitlab.nix
   ./services/misc/gitolite.nix
   ./services/misc/gpsd.nix
+  ./services/misc/huginn.nix
   ./services/misc/ihaskell.nix
   ./services/misc/mantisbt.nix
   ./services/misc/mathics.nix
diff --git a/nixos/modules/services/misc/huginn.nix b/nixos/modules/services/misc/huginn.nix
new file mode 100644
index 000000000000..932d3aef6694
--- /dev/null
+++ b/nixos/modules/services/misc/huginn.nix
@@ -0,0 +1,728 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.huginn;
+
+  ruby = cfg.packages.huginn.ruby;
+
+  bundler = pkgs.bundler;
+
+  gemHome = "${cfg.packages.huginn.env}/${ruby.gemPath}";
+
+  unicornFile = cfg.unicornConfig;
+
+  procFile = cfg.procFileConfig;
+
+  envFile = cfg.envFileConfig;
+
+  serve_static_files = (if cfg.enableUnicorn then false else true);
+
+  huginnEnv = {
+    LD_LIBRARY_PATH = "${pkgs.curl.out}/lib:${pkgs.postgresql}/lib";
+    GEM_HOME = gemHome;
+    BUNDLE_GEMFILE = "${cfg.packages.huginn}/share/huginn/Gemfile";
+    UNICORN_PATH = "${cfg.statePath}/";
+    HUGINN_PATH = "${cfg.packages.huginn}/share/huginn/";
+    HUGINN_STATE_PATH = "${cfg.statePath}";
+    HUGINN_UPLOADS_PATH = "${cfg.statePath}/uploads";
+    HUGINN_LOG_PATH = "${cfg.statePath}/log/huginn.log";
+    RAILS_ENV = "production";
+    #if variable exists at all its considered true.
+    RAILS_SERVE_STATIC_FILES = (if serve_static_files then "true" else "");
+    # I set this by hand because I wanted to maintain sessions between restarts.
+    #I totally know what I am doing security wise.
+    APP_SECRET_TOKEN= cfg.appSecretToken;
+    DOMAIN=(if !cfg.enableUnicorn then cfg.host else "");
+    PORT=(if !cfg.enableUnicorn then toString cfg.port else "");
+    DATABASE_HOST=cfg.databaseHost;
+    DATABASE_PORT=(toString cfg.databasePort);
+    DATABASE_ADAPTER="postgresql";
+    DATABASE_ENCODING="utf8";
+    DATABASE_RECONNECT="true";
+    DATABASE_NAME= cfg.databaseName;
+    DATABASE_POOL= (toString cfg.databasePool);
+    DATABASE_USERNAME=cfg.databaseUser;
+    DATABASE_PASSWORD=cfg.databasePassword;
+    # Optionally set an asset host
+    ASSET_HOST=cfg.assetHost;
+    FORCE_SSL= (if cfg.forceSSL then "true" else "false");
+    INVITATION_CODE=cfg.registration.invitationCode;
+    SKIP_INVITATION_CODE=(if cfg.registration.skipInvitation then "true" else "false");
+    REQUIRE_CONFIRMED_EMAIL=(if cfg.registration.requireConfirmation then "true" else "false");
+    ALLOW_UNCONFIRMED_ACCESS_FOR=cfg.registration.unconfirmedDuration;
+    CONFIRM_WITHIN=cfg.registration.confirmWithin;
+    MIN_PASSWORD_LENGTH=(toString cfg.registration.minPassword);
+    RESET_PASSWORD_WITHIN=cfg.registration.resetWithin;
+    LOCK_STRATEGY=(if cfg.registration.enableUserLockout then  "failed_attempts" else "none");
+    MAX_FAILED_LOGIN_ATTEMPTS=(toString cfg.registration.maxFailedLogin);
+    UNLOCK_STRATEGY=cfg.registration.unlockStrategy;
+    UNLOCK_AFTER=cfg.registration.unlockAfter;
+    REMEMBER_FOR=cfg.registration.sessionDuration;
+    IMPORT_DEFAULT_SCENARIO_FOR_ALL_USERS=(if cfg.registration.enableScenarioDefaults then "true" else "false");
+    DEFAULT_SCENARIO_FILE=cfg.registration.defaultScenario;
+    SMTP_DOMAIN=cfg.smtp.domain;
+    SMTP_USER_NAME=cfg.smtp.user;
+    SMTP_PASSWORD=cfg.smtp.password;
+    SMTP_SERVER=cfg.smtp.server;
+    SMTP_PORT=(toString cfg.smtp.port);
+    SMTP_AUTHENTICATION=cfg.smtp.authenticationType;
+    SMTP_ENABLE_STARTTLS_AUTO=(if cfg.smtp.enableTLS then "true" else "false");
+    EMAIL_FROM_ADDRESS=cfg.smtp.fromAddress;
+    AGENT_LOG_LENGTH=(toString cfg.agentLogLength);
+    TWITTER_OAUTH_KEY=cfg.oauth.twitterKey;
+    TWITTER_OAUTH_SECRET=cfg.oauth.twitterSecret;
+    THIRTY_SEVEN_SIGNALS_OAUTH_KEY=cfg.oauth.thirtySevenSignalsKey;
+    THIRTY_SEVEN_SIGNALS_OAUTH_SECRET=cfg.oauth.thirtySevenSignalsSecret;
+    GITHUB_OAUTH_KEY=cfg.oauth.gitHubKey;
+    GITHUB_OAUTH_SECRET=cfg.oauth.gitHubSecret;
+    TUMBLR_OAUTH_KEY=cfg.oauth.tumblrKey;
+    TUMBLR_OAUTH_SECRET=cfg.oauth.tumblrSecret;
+    DROPBOX_OAUTH_KEY=cfg.oauth.dropBoxKey;
+    DROPBOX_OAUTH_SECRET=cfg.oauth.dropBoxSecret;
+    WUNDERLIST_OAUTH_KEY=cfg.oauth.wunderlistKey;
+    WUNDERLIST_OAUTH_SECRET=cfg.oauth.wunderlistSecret;
+    EVERNOTE_OAUTH_KEY=cfg.oauth.everNoteKey;
+    EVERNOTE_OAUTH_SECRET=cfg.oauth.everNoteSecret;
+    AWS_ACCESS_KEY_ID=cfg.oauth.awsKeyId;
+    AWS_ACCESS_KEY=cfg.oauth.awsKey;
+    FARADAY_HTTP_BACKEND="typhoeus";
+    DEFAULT_HTTP_USER_AGENT=cfg.user_agent;
+    ALLOW_JSONPATH_EVAL=(if cfg.allowUnsafeEval then "true" else "false");
+    ENABLE_INSECURE_AGENTS=(if cfg.allowUnsafeAgents then "true" else "false");
+    ENABLE_SECOND_PRECISION_SCHEDULE=(if cfg.allowPreciseSchedule then "true" else "false");
+    SCHEDULER_FREQUENCY=cfg.scheduleFrequency;
+    EVENT_EXPIRATION_CHECK=cfg.eventExperationCheck;
+    TIMEZONE=cfg.timeZone;
+    FAILED_JOBS_TO_KEEP=(toString cfg.failedJobs);
+    DELAYED_JOB_MAX_RUNTIME=(toString cfg.delayedJobMaxTime);
+    DELAYED_JOB_SLEEP_DELAY=(toString cfg.delayedJobSleep);
+};
+  #don't polute env with empty vars
+  filteredHuginnEnv = filterAttrs(n: v: v!= "") huginnEnv;
+#################################################################################
+#### Environment file for Huginn
+#################################################################################
+  envFileRaw = pkgs.writeText "envfile" ''
+#empty file everything is in the env properly.
+  '';
+#################################################################################
+#### Unicorn file for Huginn
+#################################################################################
+  unicornRaw = pkgs.writeText "unicorn.rb" ''
+#wd = File.expand_path(File.join(File.dirname(__FILE__), '..'))
+wd = "${cfg.packages.huginn}/share/huginn"
+app_path = wd
+
+worker_processes ${toString cfg.unicornWorkers}
+preload_app true
+timeout 180
+listen "${toString cfg.huginnSocket}"
+
+working_directory app_path
+
+rails_env = ENV['RAILS_ENV'] || 'production'
+
+# Log everything to one file
+stderr_path "${cfg.statePath}/log/unicorn.log"
+stdout_path "${cfg.statePath}/log/unicorn.log"
+
+# Set master PID location
+pid "${cfg.statePath}/tmp/pids/unicorn.pid"
+
+before_fork do |server, worker|
+  ActiveRecord::Base.connection.disconnect!
+  old_pid = "#{server.config[:pid]}.oldbin"
+  if File.exist?(old_pid) && server.pid != old_pid
+    begin
+      Process.kill("QUIT", File.read(old_pid).to_i)
+    rescue Errno::ENOENT, Errno::ESRCH
+      # someone else did our job for us
+    end
+  end
+end
+
+after_fork do |server, worker|
+  ActiveRecord::Base.establish_connection
+end
+  '';
+
+#################################################################################
+#### procfile file for Huginn
+#################################################################################
+  procFileRaw = pkgs.writeText "procfile" ''
+${if cfg.enableUnicorn then ''
+web: bundle exec unicorn -c ${unicornFile}
+'' else ''
+web: bundle exec rails server -p ${toString cfg.port} -b ${cfg.listenAddress} -P ${cfg.statePath}/tmp/pids/rails.pid
+''}
+jobs: bundle exec rails runner bin/threaded.rb  -P ${cfg.statePath}/tmp/pids/runner.pid
+  '';
+
+
+  huginn-rake = pkgs.stdenv.mkDerivation rec {
+    name = "huginn-rake";
+    buildInputs = [ cfg.packages.huginn cfg.packages.huginn.env pkgs.makeWrapper ];
+    phases = "installPhase fixupPhase";
+    buildPhase = "";
+    installPhase = ''
+      mkdir -p $out/bin
+      makeWrapper ${cfg.packages.huginn.env}/bin/bundle $out/bin/huginn-bundle \
+          ${concatStrings (mapAttrsToList (name: value: "--set ${name} '${value}' ") filteredHuginnEnv)} \
+          --set HUGINN_CONFIG_PATH '${cfg.packages.huginn}/share/huginn/config' \
+          --set PATH '${lib.makeBinPath [ config.services.postgresql.package ]}:$PATH' \
+          --set RAKEOPT '-f ${cfg.packages.huginn}/share/huginn/Rakefile' \
+          --run 'cd ${cfg.packages.huginn}/share/huginn'
+      makeWrapper $out/bin/huginn-bundle $out/bin/huginn-rake \
+          --add-flags "exec rake"
+     '';
+  };
+
+in {
+
+  options = {
+    services.huginn = {
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable the huginn service.
+        '';
+      };
+
+      packages.huginn = mkOption {
+        type = types.package;
+        default = pkgs.huginn;
+        description = "Reference to the huginn package";
+      };
+
+      huginnSocket = mkOption {
+         type = types.str;
+         default = "${cfg.statePath}/tmp/sockets/huginn.socket";
+         description = "the unicorn socket huginn is using";
+      };
+      statePath = mkOption {
+        type = types.str;
+        default = "/var/huginn";
+        description = "Huginn state directory, logs are stored here.";
+      };
+
+      appSecretToken = mkOption {
+        type = types.str;
+        default = "";
+        description = "Huginn session storage key. Random will generate a new one each time huginn is started.";
+      };
+
+      initialUser = mkOption {
+        type = types.str;
+        default = "admin";
+        description = "initial user to seed db with";
+      };
+
+      initialPassword = mkOption {
+        type = types.str;
+        default = "password";
+        description = "initial password to seed db with.";
+      };
+
+      port = mkOption {
+        type = types.int;
+        default = 3000;
+        description = "When using rails what port huginn listens to for connections.";
+      };
+
+      enableUnicorn = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Use unicorn server instead of built in rails one.";
+      };
+
+      unicornConfig = mkOption {
+        type = types.path;
+        default = unicornRaw;
+        defaultText = "unicorn.rb";
+        example = literalExample ''pkgs.writeText "unicorn.rb" "# my custom ruby unicorn file ..."'';
+        description = ''
+          Override the unicorn config file used by Huginn. By default,
+          NixOS generates one automatically.
+        '';
+      };
+
+      procFileConfig = mkOption {
+        type = types.path;
+        default = procFileRaw;
+        defaultText = "procfile";
+        example = literalExample ''pkgs.writeText "procfile" "# my custom procfile file ..."'';
+        description = ''
+          Override the procfile used by Huginn. By default,
+          NixOS generates one automatically.
+        '';
+      };
+
+      envFileConfig = mkOption {
+        type = types.path;
+        default = envFileRaw;
+        defaultText = "envfile";
+        example = literalExample ''pkgs.writeText "envfile" "# my custom envfile file ..."'';
+        description = ''
+          Override the envfile used by Huginn. By default,
+          NixOS generates one automatically.
+        '';
+      };
+      user_agent = mkOption {
+        type = types.str;
+        default = "Huginn - https://github.com/cantino/huginn";
+        description = "When huginn makes request the user agent string it presents.";
+      };
+      host = mkOption {
+        type = types.str;
+        default = "localhost";
+        description = "Hostname for huginn service, defaults to localhost.";
+      };
+
+      listenAddress = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = "When using rails what interface huginn listens to for connections.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "huginn";
+        description = "User to run huginn and all related services.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "huginn";
+        description = "Group to run huginn and all related services.";
+      };
+
+      databaseName = mkOption {
+        type = types.str;
+        default = "huginn";
+        description = "Huginn's database name";
+      };
+
+      databasePool = mkOption {
+        type = types.int;
+        default = 10;
+        description = "Number of connections for huginn to pool to database";
+      };
+
+      databaseUser = mkOption {
+        type = types.str;
+        default = "huginn";
+        description = "Huginn's database username";
+      };
+
+      databasePassword = mkOption {
+        type = types.str;
+        default = "";
+        description = "Huginn's database password, if left blank a random one is generated for you";
+      };
+
+      databaseHost = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = "Huginn's database address";
+      };
+
+      databasePort = mkOption {
+        type = types.int;
+        default = 5432;
+        description = "Huginn's database password, if left blank a random one is generated for you";
+      };
+
+      assetHost = mkOption {
+        type = types.str;
+        default = "";
+        description = "Huginn's asset host. for serving assets from some other cdn";
+      };
+
+      forceSSL = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Force all connections to huginn to come in over ssl or not.";
+      };
+
+      agentLogLength = mkOption {
+        type = types.int;
+        default = 200;
+        description = "The number of logs lines to keep per agent.";
+      };
+
+      allowUnsafeEval = mkOption {
+        type = types.bool;
+        default = false;
+        description = "You should not allow this option a shared huginn box. It is insecure.";
+      };
+
+      allowUnsafeAgents = mkOption {
+        type = types.bool;
+        default = false;
+        description = "You should not allow this option a shared huginn box. It gives shell access to users.";
+      };
+
+      allowPreciseSchedule = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Allows for people to schedule tasks on a per second basis. Can lead to overload";
+      };
+
+      scheduleFrequency = mkOption {
+        type = types.str;
+        default = "0.3";
+        description = "Default value of 0.3 increasing this will help reduce load, at expense of timing accuracy";
+      };
+
+       eventExperationCheck = mkOption {
+        type = types.str;
+        default = "6h";
+        description = "How often scheduler cleans up expired events";
+      };
+
+      timeZone = mkOption {
+        type = types.str;
+        default = "UTC";
+        description = "The timeone huginn is set to.  use rake time:zones:local to see correct format for your zone";
+      };
+
+      failedJobs = mkOption {
+        type = types.int;
+        default = 100;
+        description = "The number of failed jobs to keep in Huginn's database";
+      };
+
+      delayedJobMaxTime = mkOption {
+        type = types.int;
+        default = 2;
+        description = "The number of minutes to let a delayed job task run";
+      };
+
+      delayedJobSleep = mkOption {
+        type = types.int;
+        default = 10;
+        description = "The number of seconds to sleep before checking for new jobs";
+      };
+
+      unicornWorkers = mkOption {
+        type = types.int;
+        default = 2;
+        description = "The number of unicorn workers to spawn";
+      };
+
+      smtp = {
+        domain = mkOption {
+          type = types.str;
+          default = "localhost";
+          description = "The SMTP domain huginn will use.";
+        };
+        user = mkOption {
+          type = types.str;
+          default = "nixosUser";
+          description = "The username used to login to the SMTP server.";
+        };
+        password = mkOption {
+          type = types.str;
+          default = "password";
+          description = "The password used to login to the SMTP server.";
+        };
+        server = mkOption {
+          type = types.str;
+          default = "localhost";
+          description = "The SMTP server you are logging into and sending mail from.";
+        };
+        port = mkOption {
+          type = types.int;
+	  default = 587;
+	  description = "The port we are connecting to on the SMTP server.";
+	};
+	authenticationType = mkOption {
+	  type = types.str;
+	  default = "plain";
+	  description = "The type of authentication method used for SMTP server.";
+	};
+	enableTLS = mkOption {
+	  type = types.bool;
+	  default = true;
+	  description = "Use TLS encryption for your connection to the SMTP server.";
+	};
+	fromAddress = mkOption {
+	  type = types.str;
+	  default = "nixos@localhost";
+	  description = "The from address in the email.";
+	};
+      };
+      oauth = {
+        twitterKey = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth key that is used for twitter access.";
+	};
+	twitterSecret = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth secret that is used for twitter access.";
+	};
+	thirtySevenSignalsKey = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth key that is used for thirty seven signals access.";
+	};
+	thirtySevenSignalsSecret = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth secret that is used for thirty seven signals access.";
+	};
+	gitHubKey = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth key that is used for git hub access.";
+	};
+	gitHubSecret = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth secret that is used for git hubr access.";
+	};
+	tumblrKey = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth key that is used for tumblr access.";
+	};
+	tumblrSecret = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth secret that is used for tumblr access.";
+	};
+        dropBoxKey = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth key that is used for drop box access.";
+	};
+	dropBoxSecret = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth secret that is used for drop box access.";
+	};
+	wunderlistKey = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth key that is used for wunderlist access.";
+	};
+	wunderlistSecret = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth secret that is used for wunderlist access.";
+	};
+	everNoteKey = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth key that is used for ever note access.";
+	};
+	everNoteSecret = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The oauth secret that is used for ever note access.";
+	};
+	awsKeyId = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The key id that is used by amazon web services.";
+	};
+	awsKey = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "The secret key that is used by amazon web services.";
+	};
+      };
+      registration = {
+        invitationCode = mkOption {
+          type = types.str;
+          default = "";
+          description = "This invitation code will be required for users to signup with your Huginn installation. if unset random will be generated";
+        };
+	skipInvitation = mkOption {
+          type = types.bool;
+          default = false;
+          description = "If true new users will not need an invitation to register";
+        };
+        requireConfirmation = mkOption {
+          type = types.bool;
+          default = false;
+          description = "If true new users will need to confrim their email address after signup";
+        };
+	unconfirmedDuration = mkOption {
+          type = types.str;
+          default = "2.days";
+          description = "requireConfirmation is true, set this to the duration in which a user needs to confirm their email address.";
+        };
+	confirmWithin =  mkOption {
+          type = types.str;
+          default = "3.days";
+          description = "Duration the email confirmation token is valid";
+        };
+	minPassword = mkOption {
+          type = types.int;
+	  default = 8;
+	  description = "Minimum length for user passwords";
+	};
+	resetWithin = mkOption {
+	  type = types.str;
+	  default = "6.hours";
+	  description = "Duration for which reset password token is valid";
+	};
+	enableUserLockout = mkOption {
+	  type = types.bool;
+	  default = true;
+	  description = "If true lock user accounts for the unlockAfter period they fail maxFailedLogin login attempts. If false to allow unlimited failed login attempts.";
+	};
+	maxFailedLogin = mkOption {
+	  type = types.int;
+	  default = 10;
+	  description = "After how many failed login attempts the account is unlocked when lockStrategy is set to failed_attempts.";
+	};
+	unlockStrategy = mkOption {
+	  type = types.str;
+	  default = "both";
+	  description = "Can be set to 'email', 'time', 'both' or 'none'. 'none' requires manual unlocking of your users!";
+	};
+	unlockAfter = mkOption {
+	  type = types.str;
+	  default = "1.hour";
+	  description = "Duration after which the user is unlocked.";
+	};
+	sessionDuration = mkOption {
+	  type = types.str;
+	  default = "4.weeks";
+	  description = "Duration for which the user will be remembered without asking for creditials again.";
+	};
+	enableScenarioDefaults = mkOption {
+	  type = types.bool;
+	  default = true;
+	  description = "Set to 'true' if you would prefer new users to start with a default set of agents";
+	};
+	defaultScenario = mkOption {
+	  type = types.str;
+	  default = "";
+	  description = "Path to a different default scenario for users to use. If blank uses standard default scenario.";
+	};
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [ huginn-rake ];
+
+    # We use postgres as the main data store.
+    services.postgresql.enable = mkDefault true;
+
+    users.extraUsers = [
+      { name = cfg.user;
+        group = cfg.group;
+        home = "${cfg.statePath}/";
+        shell = "${pkgs.bash}/bin/bash";
+        uid = config.ids.uids.huginn;
+      }
+    ];
+
+    users.extraGroups = [
+      { name = cfg.group;
+        gid = config.ids.gids.huginn;
+      }
+    ];
+
+    systemd.services.huginn = {
+      after = [ "network.target" "postgresql.service" ];
+      wantedBy = [ "multi-user.target" ];
+      environment = filteredHuginnEnv;
+      path = with pkgs; [
+        config.services.postgresql.package
+      ];
+      preStart = ''
+        rm -rf ${cfg.statePath}/tmp
+        mkdir -p ${cfg.statePath}/log
+        mkdir -p ${cfg.statePath}/tmp/pids
+	mkdir -p ${cfg.statePath}/tmp/cache
+        mkdir -p ${cfg.statePath}/tmp/sockets
+
+        touch ${cfg.statePath}/tmp/secrets
+	if [ "${cfg.appSecretToken}" = "" ]; then
+	  printf "APP_SECRET_TOKEN=" >>  ${cfg.statePath}/tmp/secrets
+          tr -dc A-Za-z0-9 < /dev/urandom 2> /dev/null | head -c 32 >> ${cfg.statePath}/tmp/secrets
+	  echo "" >> ${cfg.statePath}/tmp/secrets
+	fi
+        if [ "${cfg.databasePassword}" = "" ]; then
+	  printf "DATABASE_PASSWORD=" >> ${cfg.statePath}/tmp/secrets
+	  if ! test -e "${cfg.statePath}/db-created"; then
+	    tr -dc A-Za-z0-9 < /dev/urandom 2> /dev/null | head -c 32 > ${cfg.statePath}/db-password
+	  fi
+          cat ${cfg.statePath}/db-password >> ${cfg.statePath}/tmp/secrets
+	  echo "" >> ${cfg.statePath}/tmp/secrets
+        fi
+        if ! test -e "${cfg.statePath}/invitation_code"; then
+           if [ "${cfg.registration.invitationCode}" = "" ]; then
+             tr -dc A-Za-z0-9 < /dev/urandom 2> /dev/null | head -c 32 > ${cfg.statePath}/invitation_code
+	   fi
+	fi
+	if [ "${cfg.registration.invitationCode}" = "" ]; then
+	  printf "INVITATION_CODE=" >> ${cfg.statePath}/tmp/secrets
+          cat ${cfg.statePath}/invitation_code >> ${cfg.statePath}/tmp/secrets
+	  echo "" >> ${cfg.statePath}/tmp/secrets
+        fi
+
+	 if [ "${cfg.databaseHost}" = "127.0.0.1" ]; then
+          if ! test -e "${cfg.statePath}/db-created"; then
+	    if [ "${cfg.databasePassword}" = "" ]; then
+	      psql postgres -c "CREATE ROLE huginn WITH LOGIN CREATEDB NOCREATEROLE NOCREATEUSER ENCRYPTED PASSWORD '`cat ${cfg.statePath}/db-password`'"
+	    else
+              psql postgres -c "CREATE ROLE huginn WITH LOGIN CREATEDB NOCREATEROLE NOCREATEUSER ENCRYPTED PASSWORD '${cfg.databasePassword}'"
+	    fi
+            ${config.services.postgresql.package}/bin/createdb --owner ${cfg.databaseUser} ${cfg.databaseName} huginn  || true
+	    if [ "${cfg.databasePassword}" = "" ]; then
+	      echo "creating db"
+              ${huginn-rake}/bin/huginn-rake db:create RAILS_ENV=production APP_SECRET_TOKEN="null" DATABASE_PASSWORD=`cat ${cfg.statePath}/db-password`
+	      echo "migrating db"
+	      ${huginn-rake}/bin/huginn-rake db:migrate RAILS_ENV=production APP_SECRET_TOKEN="null" DATABASE_PASSWORD=`cat ${cfg.statePath}/db-password`
+	      echo "seeding db"
+	      ${huginn-rake}/bin/huginn-rake db:seed RAILS_ENV=production APP_SECRET_TOKEN="null" SEED_USERNAME=${cfg.initialUser} SEED_PASSWORD=${cfg.initialPassword} DATABASE_PASSWORD=`cat ${cfg.statePath}/db-password` SKIP_INVITATION_CODE=true REQUIRE_CONFIRMED_EMAIL=false
+	    else
+	      echo "creating db"
+              ${huginn-rake}/bin/huginn-rake db:create RAILS_ENV=production APP_SECRET_TOKEN="null"
+	      echo "migrating db"
+	      ${huginn-rake}/bin/huginn-rake db:migrate RAILS_ENV=production APP_SECRET_TOKEN="null"
+	      echo "seeding db"
+	      ${huginn-rake}/bin/huginn-rake db:seed RAILS_ENV=production APP_SECRET_TOKEN="null" SEED_USERNAME=${cfg.initialUser} SEED_PASSWORD=${cfg.initialPassword} SKIP_INVITATION_CODE=true REQUIRE_CONFIRMED_EMAIL=false
+	    fi
+	    touch "${cfg.statePath}/db-created"
+          fi
+        fi
+	#always migrate in case of upgrades
+        if [ "${cfg.databasePassword}" = "" ]; then
+          ${huginn-rake}/bin/huginn-rake db:migrate RAILS_ENV=production APP_SECRET_TOKEN="null" DATABASE_PASSWORD=`cat ${cfg.statePath}/db-password`
+        else
+	  ${huginn-rake}/bin/huginn-rake db:migrate RAILS_ENV=production APP_SECRET_TOKEN="null"
+	fi
+
+        chown -R ${cfg.user}:${cfg.group} ${cfg.statePath}/
+        chmod -R ug+rwX,o-rwx+X ${cfg.statePath}/
+      '';
+
+      serviceConfig = {
+        PermissionsStartOnly = true; # preStart must be run as root
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        TimeoutSec = "300";
+        Restart = "on-failure";
+        WorkingDirectory = "${cfg.packages.huginn}/share/huginn";
+	ExecStart = "${cfg.packages.huginn.env}/bin/bundle exec foreman start -d . -e ${cfg.statePath}/tmp/secrets,${envFile} -f ${procFile}";
+      };
+
+    };
+
+  };
+  meta.doc = ./huginn.xml;
+}
diff --git a/nixos/modules/services/misc/huginn.xml b/nixos/modules/services/misc/huginn.xml
new file mode 100644
index 000000000000..f7c61f596784
--- /dev/null
+++ b/nixos/modules/services/misc/huginn.xml
@@ -0,0 +1,102 @@
+<chapter xmlns="http://docbook.org/ns/docbook"
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xmlns:xi="http://www.w3.org/2001/XInclude"
+         version="5.0"
+         xml:id="module-services-huginn">
+
+<title>Huginn</title>
+
+<para>Huginn is a platform for agents.</para>
+
+<section><title>Prerequisites</title>
+
+<para>Huginn by default listens for connecions on localhost at port 3000. however,
+if enableUnicorn = true it will listen on a socket
+<literal>/${hugin.statePath/tmp/sockets/huginn.socket</literal>. You need to configure a
+webserver to proxy HTTP requests to the socket.</para>
+
+<para>For instance, the following configuration could be used to use nginx as
+    frontend proxy:
+
+<programlisting>
+services.httpd = {
+  enable = true;
+  enableSSL = false;
+  adminAddr = "mog@localhost";
+  virtualHosts =
+  [{
+    hostName = "localhost";
+    serverAliases = ["localhost"];
+      extraConfig = ''
+        DocumentRoot ${pkgs.huginn}/share/huginn/public
+        &lt;Directory  ${pkgs.huginn}/share/huginn/public&gt;
+           Require all granted
+           AllowOverride all
+           Options -MultiViews
+        &lt;/Directory&gt;
+      # prevent a forward proxy!
+      ProxyRequests off
+      # User-Agent / browser identification is used from the original client
+      ProxyVia Off
+      ProxyPreserveHost On
+      &lt;Proxy *&gt;
+        Order deny,allow
+        Allow from all
+      &lt;/Proxy&gt;
+      ProxyPass /assets !
+      ProxyPass / unix:${config.services.huginn.huginnSocket}|http://localhost/
+      ProxyPassReverse / unix:${config.services.huginn.huginnSocket}|http://localhost/
+        '';
+        }
+  ];
+};
+</programlisting>
+</para>
+
+</section>
+
+<section><title>Configuring</title>
+
+<para>Huginn depends on both PostgreSQL. It will automatically enable it and create a role and database for postgreSQL.
+</para>
+
+<para>The default state dir is <literal>/var/huginn</literal>. This is where
+all data like the repositories and uploads will be stored.</para>
+
+<para>A basic configuration with some custom settings could look like this:
+
+<programlisting>
+services.huginn = {
+  enable = true;
+};
+</programlisting>
+</para>
+
+<para>Refer to <xref linkend="ch-options" /> for all available configuration
+options for the <literal>services.huginn</literal> module.</para>
+
+</section>
+
+<section><title>Maintenance</title>
+
+<para>You can run Huginn's rake tasks with <literal>huginn-rake</literal>
+which will be available on the system when huginn is enabled. You will
+have to run the command as the user that you configured to run huginn
+with.</para>
+
+<para>For example, to get timezone choices:
+
+<programlisting>
+$ sudo -u huginn -H huginn-rake time:zones:all
+</programlisting>
+
+A list of all availabe rake tasks can be obtained by running:
+
+<programlisting>
+$ sudo -u huginn -H huginn-rake -T
+</programlisting>
+</para>
+
+</section>
+
+</chapter>
diff --git a/pkgs/applications/misc/huginn/Gemfile b/pkgs/applications/misc/huginn/Gemfile
new file mode 100644
index 000000000000..af27c9ba3451
--- /dev/null
+++ b/pkgs/applications/misc/huginn/Gemfile
@@ -0,0 +1,169 @@
+Encoding.default_external = Encoding::UTF_8
+Encoding.default_internal = Encoding::UTF_8
+
+source 'https://rubygems.org'
+
+# Ruby 2.0 is the minimum requirement
+ruby ['2.0.0', RUBY_VERSION].max
+# Introduces a scope for gem loading based on a condition
+def if_true(condition)
+  if condition
+    yield
+  else
+    # When not including the gems, we still want our Gemfile.lock
+    # to include them, so we scope them to an unsupported platform.
+    platform :ruby_18, &proc
+  end
+end
+
+# Optional libraries.  To conserve RAM, comment out any that you don't need,
+# then run `bundle` and commit the updated Gemfile and Gemfile.lock.
+gem 'twilio-ruby', '~> 3.11.5'    # TwilioAgent
+gem 'ruby-growl', '~> 4.1.0'      # GrowlAgent
+gem 'net-ftp-list', '~> 3.2.8'    # FtpsiteAgent
+gem 'wunderground', '~> 1.2.0'    # WeatherAgent
+gem 'forecast_io', '~> 2.0.0'     # WeatherAgent
+gem 'rturk', '~> 2.12.1'          # HumanTaskAgent
+gem 'hipchat', '~> 1.2.0'         # HipchatAgent
+gem 'xmpp4r',  '~> 0.5.6'         # JabberAgent
+gem 'mqtt'                        # MQTTAgent
+gem 'slack-notifier', '~> 1.0.0'  # SlackAgent
+gem 'hypdf', '~> 1.0.10'          # PDFInfoAgent
+
+# Weibo Agents
+gem 'weibo_2', github: 'cantino/weibo_2', branch: 'master'
+
+# GoogleCalendarPublishAgent
+gem "google-api-client"
+
+# Twitter Agents
+gem 'twitter', '~> 5.14.0' # Must to be loaded before cantino-twitter-stream.
+gem 'twitter-stream', github: 'cantino/twitter-stream', branch: 'huginn'
+gem 'omniauth-twitter'
+
+# Tumblr Agents
+gem 'tumblr_client', github: 'tumblr/tumblr_client', branch: 'master'  # '>= 0.8.5'
+gem 'omniauth-tumblr'
+
+# Dropbox Agents
+gem 'dropbox-api'
+gem 'omniauth-dropbox'
+
+# UserLocationAgent
+gem 'haversine'
+
+# EvernoteAgent
+gem 'omniauth-evernote'
+gem 'evernote_oauth'
+
+# LocalFileAgent (watch functionality)
+gem 'listen', '~> 3.0.5', require: false
+
+# S3Agent
+gem 'aws-sdk-core', '~> 2.2.15'
+
+# Optional Services.
+gem 'omniauth-37signals'          # BasecampAgent
+gem 'omniauth-wunderlist', github: 'wunderlist/omniauth-wunderlist', ref: 'd0910d0396107b9302aa1bc50e74bb140990ccb8'
+
+# Bundler <1.5 does not recognize :x64_mingw as a valid platform name.
+# Unfortunately, it can't self-update because it errors when encountering :x64_mingw.
+unless Gem::Version.new(Bundler::VERSION) >= Gem::Version.new('1.5.0')
+  STDERR.puts "Bundler >=1.5.0 is required.  Please upgrade bundler with 'gem install bundler'"
+  exit 1
+end
+
+gem 'ace-rails-ap', '~> 2.0.1'
+gem 'bootstrap-kaminari-views', '~> 0.0.3'
+gem 'bundler', '>= 1.5.0'
+gem 'coffee-rails', '~> 4.1.1'
+gem 'daemons', '~> 1.1.9'
+gem 'delayed_job', '~> 4.1.0'
+gem 'delayed_job_active_record', github: 'collectiveidea/delayed_job_active_record', branch: 'master'
+gem 'devise', '~> 3.5.4'
+gem 'em-http-request', '~> 1.1.2'
+gem 'faraday', '~> 0.9.0'
+gem 'faraday_middleware', github: 'lostisland/faraday_middleware', branch: 'master'  # '>= 0.10.1'
+gem 'feed-normalizer'
+gem 'font-awesome-sass', '~> 4.3.2'
+gem 'foreman', '~> 0.63.0'
+# geokit-rails doesn't work with geokit 1.8.X but it specifies ~> 1.5
+# in its own Gemfile.
+gem 'geokit', '~> 1.8.4'
+gem 'geokit-rails', '~> 2.0.1'
+gem 'httparty', '~> 0.13'
+gem 'httmultiparty', '~> 0.3.16'
+gem 'jquery-rails', '~> 3.1.3'
+gem 'huginn_agent', '~> 0.4.0'
+gem 'json', '~> 1.8.1'
+gem 'jsonpathv2', '~> 0.0.8'
+gem 'kaminari', '~> 0.16.1'
+gem 'kramdown', '~> 1.3.3'
+gem 'liquid', '~> 3.0.3'
+gem 'mini_magick'
+gem 'multi_xml'
+gem 'nokogiri', '1.6.8'
+gem 'omniauth'
+gem 'rails', '4.2.7.1'
+gem 'rufus-scheduler', '~> 3.0.8', require: false
+gem 'sass-rails',   '~> 5.0.6'
+gem 'select2-rails', '~> 3.5.4'
+gem 'spectrum-rails'
+gem 'string-scrub'	# for ruby <2.1
+gem 'therubyracer', '~> 0.12.2'
+gem 'typhoeus', '~> 0.6.3'
+gem 'uglifier', '~> 2.7.2'
+
+group :development do
+  gem 'better_errors', '~> 1.1'
+  gem 'binding_of_caller'
+  gem 'quiet_assets'
+  gem 'guard', '~> 2.13.0'
+  gem 'guard-livereload', '~> 2.5.1'
+  gem 'guard-rspec', '~> 4.6.4'
+  gem 'rack-livereload', '~> 0.3.16'
+  gem 'letter_opener_web'
+
+  gem 'capistrano', '~> 3.4.0'
+  gem 'capistrano-rails', '~> 1.1'
+  gem 'capistrano-bundler', '~> 1.1.4'
+
+  if_true(ENV['SPRING']) do
+    gem 'spring-commands-rspec', '~> 1.0.4'
+    gem 'spring', '~> 1.6.3'
+  end
+
+  group :test do
+    gem 'coveralls', '~> 0.7.4', require: false
+    gem 'capybara-select2', require: false
+    gem 'delorean'
+    gem 'poltergeist'
+    gem 'pry-rails'
+    gem 'pry-byebug'
+    gem 'rr'
+    gem 'rspec', '~> 3.5'
+    gem 'rspec-collection_matchers', '~> 1.1.0'
+    gem 'rspec-rails', '~> 3.5.1'
+    gem 'rspec-html-matchers', '~> 0.7'
+    gem 'shoulda-matchers'
+    gem 'vcr'
+    gem 'webmock', '~> 1.17.4', require: false
+    gem 'database_cleaner', '~> 1.5.3'
+  end
+end
+
+group :production do
+  gem 'rack', '> 1.5.0'
+  gem 'unicorn', '~> 4.9.0'
+end
+
+# Platform requirements.
+gem 'ffi', '>= 1.9.4'		# required by typhoeus; 1.9.4 has fixes for *BSD.
+gem 'tzinfo', '>= 1.2.0'	# required by rails; 1.2.0 has support for *BSD and Solaris.
+# Windows does not have zoneinfo files, so bundle the tzinfo-data gem.
+gem 'tzinfo-data', platforms: [:mingw, :mswin, :x64_mingw]
+
+gem "activerecord-nulldb-adapter"
+gem 'pg', '~> 0.18.3'
+gem 'dotenv'
+gem 'dotenv-rails'
diff --git a/pkgs/applications/misc/huginn/Gemfile.lock b/pkgs/applications/misc/huginn/Gemfile.lock
new file mode 100644
index 000000000000..c677494b37ef
--- /dev/null
+++ b/pkgs/applications/misc/huginn/Gemfile.lock
@@ -0,0 +1,696 @@
+GIT
+  remote: git://github.com/cantino/twitter-stream.git
+  revision: f7e7edb0bae013bffabf3598e7147773d9fd370f
+  branch: huginn
+  specs:
+    twitter-stream (0.1.15)
+      eventmachine (~> 1.0.7)
+      http_parser.rb (~> 0.6.0)
+      simple_oauth (~> 0.3.0)
+
+GIT
+  remote: git://github.com/cantino/weibo_2.git
+  revision: 00e57d29d8252126014b038cd738b02e05e4cfc5
+  branch: master
+  specs:
+    weibo_2 (0.1.7)
+      hashie (~> 2.0.4)
+      multi_json (~> 1)
+      oauth2 (~> 0.9.1)
+      rest-client (~> 1.8)
+
+GIT
+  remote: git://github.com/collectiveidea/delayed_job_active_record.git
+  revision: 36f434c4fd660e8f11ce932be117e9c71dde7212
+  branch: master
+  specs:
+    delayed_job_active_record (4.1.1)
+      activerecord (>= 3.0, < 5.1)
+      delayed_job (>= 3.0, < 5)
+
+GIT
+  remote: git://github.com/lostisland/faraday_middleware.git
+  revision: c5836ae55857272732b33eb0e0a98d60e995a376
+  branch: master
+  specs:
+    faraday_middleware (0.10.0)
+      faraday (>= 0.7.4, < 0.10)
+
+GIT
+  remote: git://github.com/tumblr/tumblr_client.git
+  revision: d7647bae2bafd557a8671ae8e60d1a30aed81bcd
+  branch: master
+  specs:
+    tumblr_client (0.8.5)
+      faraday (~> 0.9.0)
+      faraday_middleware (~> 0.9)
+      json
+      mime-types
+      oauth
+      simple_oauth
+
+GIT
+  remote: git://github.com/wunderlist/omniauth-wunderlist.git
+  revision: d0910d0396107b9302aa1bc50e74bb140990ccb8
+  ref: d0910d0396107b9302aa1bc50e74bb140990ccb8
+  specs:
+    omniauth-wunderlist (0.0.1)
+      omniauth (~> 1.0)
+      omniauth-oauth2 (~> 1.1)
+
+GEM
+  remote: https://rubygems.org/
+  specs:
+    ace-rails-ap (2.0.1)
+    actionmailer (4.2.7.1)
+      actionpack (= 4.2.7.1)
+      actionview (= 4.2.7.1)
+      activejob (= 4.2.7.1)
+      mail (~> 2.5, >= 2.5.4)
+      rails-dom-testing (~> 1.0, >= 1.0.5)
+    actionpack (4.2.7.1)
+      actionview (= 4.2.7.1)
+      activesupport (= 4.2.7.1)
+      rack (~> 1.6)
+      rack-test (~> 0.6.2)
+      rails-dom-testing (~> 1.0, >= 1.0.5)
+      rails-html-sanitizer (~> 1.0, >= 1.0.2)
+    actionview (4.2.7.1)
+      activesupport (= 4.2.7.1)
+      builder (~> 3.1)
+      erubis (~> 2.7.0)
+      rails-dom-testing (~> 1.0, >= 1.0.5)
+      rails-html-sanitizer (~> 1.0, >= 1.0.2)
+    activejob (4.2.7.1)
+      activesupport (= 4.2.7.1)
+      globalid (>= 0.3.0)
+    activemodel (4.2.7.1)
+      activesupport (= 4.2.7.1)
+      builder (~> 3.1)
+    activerecord (4.2.7.1)
+      activemodel (= 4.2.7.1)
+      activesupport (= 4.2.7.1)
+      arel (~> 6.0)
+    activerecord-nulldb-adapter (0.3.3)
+      activerecord (>= 2.0.0)
+    activesupport (4.2.7.1)
+      i18n (~> 0.7)
+      json (~> 1.7, >= 1.7.7)
+      minitest (~> 5.1)
+      thread_safe (~> 0.3, >= 0.3.4)
+      tzinfo (~> 1.1)
+    addressable (2.4.0)
+    arel (6.0.3)
+    aws-sdk-core (2.2.37)
+      jmespath (~> 1.0)
+    bcrypt (3.1.11)
+    better_errors (1.1.0)
+      coderay (>= 1.0.0)
+      erubis (>= 2.6.6)
+    binding_of_caller (0.7.2)
+      debug_inspector (>= 0.0.1)
+    bootstrap-kaminari-views (0.0.5)
+      kaminari (>= 0.13)
+      rails (>= 3.1)
+    buftok (0.2.0)
+    builder (3.2.2)
+    byebug (9.0.5)
+    capistrano (3.4.1)
+      i18n
+      rake (>= 10.0.0)
+      sshkit (~> 1.3)
+    capistrano-bundler (1.1.4)
+      capistrano (~> 3.1)
+      sshkit (~> 1.2)
+    capistrano-rails (1.1.7)
+      capistrano (~> 3.1)
+      capistrano-bundler (~> 1.1)
+    capybara (2.8.1)
+      addressable
+      mime-types (>= 1.16)
+      nokogiri (>= 1.3.3)
+      rack (>= 1.0.0)
+      rack-test (>= 0.5.4)
+      xpath (~> 2.0)
+    capybara-select2 (1.0.1)
+      capybara
+      rspec
+    chronic (0.10.2)
+    cliver (0.3.2)
+    coderay (1.1.1)
+    coffee-rails (4.1.1)
+      coffee-script (>= 2.2.0)
+      railties (>= 4.0.0, < 5.1.x)
+    coffee-script (2.4.1)
+      coffee-script-source
+      execjs
+    coffee-script-source (1.10.0)
+    concurrent-ruby (1.0.2)
+    cookiejar (0.3.3)
+    coveralls (0.7.12)
+      multi_json (~> 1.10)
+      rest-client (>= 1.6.8, < 2)
+      simplecov (~> 0.9.1)
+      term-ansicolor (~> 1.3)
+      thor (~> 0.19.1)
+    crack (0.4.3)
+      safe_yaml (~> 1.0.0)
+    daemons (1.1.9)
+    database_cleaner (1.5.3)
+    debug_inspector (0.0.2)
+    delayed_job (4.1.2)
+      activesupport (>= 3.0, < 5.1)
+    delorean (2.1.0)
+      chronic
+    devise (3.5.10)
+      bcrypt (~> 3.0)
+      orm_adapter (~> 0.1)
+      railties (>= 3.2.6, < 5)
+      responders
+      thread_safe (~> 0.1)
+      warden (~> 1.2.3)
+    diff-lcs (1.2.5)
+    docile (1.1.5)
+    domain_name (0.5.20160826)
+      unf (>= 0.0.5, < 1.0.0)
+    dotenv (2.1.1)
+    dotenv-rails (2.1.1)
+      dotenv (= 2.1.1)
+      railties (>= 4.0, < 5.1)
+    dropbox-api (0.4.2)
+      hashie
+      multi_json
+      oauth
+    em-http-request (1.1.5)
+      addressable (>= 2.3.4)
+      cookiejar (!= 0.3.1)
+      em-socksify (>= 0.3)
+      eventmachine (>= 1.0.3)
+      http_parser.rb (>= 0.6.0)
+    em-socksify (0.3.1)
+      eventmachine (>= 1.0.0.beta.4)
+    em-websocket (0.5.1)
+      eventmachine (>= 0.12.9)
+      http_parser.rb (~> 0.6.0)
+    equalizer (0.0.11)
+    erector (0.10.0)
+      treetop (>= 1.2.3)
+    erubis (2.7.0)
+    ethon (0.9.0)
+      ffi (>= 1.3.0)
+    eventmachine (1.0.9.1)
+    evernote-thrift (1.25.2)
+    evernote_oauth (0.2.3)
+      evernote-thrift
+      oauth (>= 0.4.1)
+    execjs (2.7.0)
+    faraday (0.9.2)
+      multipart-post (>= 1.2, < 3)
+    feed-normalizer (1.5.2)
+      hpricot (>= 0.6)
+      simple-rss (>= 1.1)
+    ffi (1.9.14)
+    font-awesome-sass (4.3.2.1)
+      sass (~> 3.2)
+    forecast_io (2.0.0)
+      faraday
+      hashie
+      multi_json
+    foreman (0.63.0)
+      thor (>= 0.13.6)
+    formatador (0.2.5)
+    geokit (1.8.5)
+      multi_json (>= 1.3.2)
+    geokit-rails (2.0.1)
+      geokit (~> 1.5)
+      rails (>= 3.0)
+    globalid (0.3.7)
+      activesupport (>= 4.1.0)
+    google-api-client (0.9.13)
+      addressable (~> 2.3)
+      googleauth (~> 0.5)
+      httpclient (~> 2.7)
+      hurley (~> 0.1)
+      memoist (~> 0.11)
+      mime-types (>= 1.6)
+      representable (~> 2.3.0)
+      retriable (~> 2.0)
+    googleauth (0.5.1)
+      faraday (~> 0.9)
+      jwt (~> 1.4)
+      logging (~> 2.0)
+      memoist (~> 0.12)
+      multi_json (~> 1.11)
+      os (~> 0.9)
+      signet (~> 0.7)
+    guard (2.13.0)
+      formatador (>= 0.2.4)
+      listen (>= 2.7, <= 4.0)
+      lumberjack (~> 1.0)
+      nenv (~> 0.1)
+      notiffany (~> 0.0)
+      pry (>= 0.9.12)
+      shellany (~> 0.0)
+      thor (>= 0.18.1)
+    guard-compat (1.2.1)
+    guard-livereload (2.5.2)
+      em-websocket (~> 0.5)
+      guard (~> 2.8)
+      guard-compat (~> 1.0)
+      multi_json (~> 1.8)
+    guard-rspec (4.6.5)
+      guard (~> 2.1)
+      guard-compat (~> 1.1)
+      rspec (>= 2.99.0, < 4.0)
+    hashie (2.0.5)
+    haversine (0.3.1)
+    hipchat (1.2.0)
+      httparty
+    hpricot (0.8.6)
+    httmultiparty (0.3.16)
+      httparty (>= 0.7.3)
+      mimemagic
+      multipart-post
+    http (0.6.4)
+      http_parser.rb (~> 0.6.0)
+    http-cookie (1.0.2)
+      domain_name (~> 0.5)
+    http_parser.rb (0.6.0)
+    httparty (0.14.0)
+      multi_xml (>= 0.5.2)
+    httpclient (2.8.2.3)
+    huginn_agent (0.4.2)
+      thor
+    hurley (0.2)
+    hypdf (1.0.13)
+      httmultiparty (~> 0.3)
+      httparty (~> 0.13)
+    i18n (0.7.0)
+    jmespath (1.3.1)
+    jquery-rails (3.1.4)
+      railties (>= 3.0, < 5.0)
+      thor (>= 0.14, < 2.0)
+    json (1.8.3)
+    jsonpathv2 (0.0.8)
+      multi_json
+    jwt (1.5.4)
+    kaminari (0.16.3)
+      actionpack (>= 3.0.0)
+      activesupport (>= 3.0.0)
+    kgio (2.10.0)
+    kramdown (1.3.3)
+    launchy (2.4.3)
+      addressable (~> 2.3)
+    letter_opener (1.4.1)
+      launchy (~> 2.2)
+    letter_opener_web (1.3.0)
+      actionmailer (>= 3.2)
+      letter_opener (~> 1.0)
+      railties (>= 3.2)
+    libv8 (3.16.14.15)
+    liquid (3.0.6)
+    listen (3.0.8)
+      rb-fsevent (~> 0.9, >= 0.9.4)
+      rb-inotify (~> 0.9, >= 0.9.7)
+    little-plugger (1.1.4)
+    logging (2.1.0)
+      little-plugger (~> 1.1)
+      multi_json (~> 1.10)
+    loofah (2.0.3)
+      nokogiri (>= 1.5.9)
+    lumberjack (1.0.10)
+    macaddr (1.7.1)
+      systemu (~> 2.6.2)
+    mail (2.6.4)
+      mime-types (>= 1.16, < 4)
+    memoist (0.15.0)
+    memoizable (0.4.2)
+      thread_safe (~> 0.3, >= 0.3.1)
+    method_source (0.8.2)
+    mime-types (2.99.2)
+    mimemagic (0.3.2)
+    mini_magick (4.5.1)
+    mini_portile2 (2.1.0)
+    minitest (5.9.0)
+    mqtt (0.4.0)
+    multi_json (1.12.1)
+    multi_xml (0.5.5)
+    multipart-post (2.0.0)
+    naught (1.1.0)
+    nenv (0.3.0)
+    net-ftp-list (3.2.9)
+    net-scp (1.2.1)
+      net-ssh (>= 2.6.5)
+    net-ssh (3.2.0)
+    netrc (0.11.0)
+    nokogiri (1.6.8)
+      mini_portile2 (~> 2.1.0)
+      pkg-config (~> 1.1.7)
+    notiffany (0.1.1)
+      nenv (~> 0.1)
+      shellany (~> 0.0)
+    oauth (0.5.1)
+    oauth2 (0.9.4)
+      faraday (>= 0.8, < 0.10)
+      jwt (~> 1.0)
+      multi_json (~> 1.3)
+      multi_xml (~> 0.5)
+      rack (~> 1.2)
+    omniauth (1.3.1)
+      hashie (>= 1.2, < 4)
+      rack (>= 1.0, < 3)
+    omniauth-37signals (1.0.5)
+      omniauth (~> 1.0)
+      omniauth-oauth2 (~> 1.0)
+    omniauth-dropbox (0.2.0)
+      omniauth-oauth (~> 1.0)
+    omniauth-evernote (1.2.1)
+      evernote-thrift
+      multi_json (~> 1.0)
+      omniauth-oauth (~> 1.0)
+    omniauth-oauth (1.1.0)
+      oauth
+      omniauth (~> 1.0)
+    omniauth-oauth2 (1.1.2)
+      faraday (>= 0.8, < 0.10)
+      multi_json (~> 1.3)
+      oauth2 (~> 0.9.3)
+      omniauth (~> 1.2)
+    omniauth-tumblr (1.2)
+      multi_json
+      omniauth-oauth (~> 1.0)
+    omniauth-twitter (1.2.1)
+      json (~> 1.3)
+      omniauth-oauth (~> 1.1)
+    orm_adapter (0.5.0)
+    os (0.9.6)
+    pg (0.18.4)
+    pkg-config (1.1.7)
+    poltergeist (1.10.0)
+      capybara (~> 2.1)
+      cliver (~> 0.3.1)
+      websocket-driver (>= 0.2.0)
+    polyglot (0.3.5)
+    pry (0.10.4)
+      coderay (~> 1.1.0)
+      method_source (~> 0.8.1)
+      slop (~> 3.4)
+    pry-byebug (3.4.0)
+      byebug (~> 9.0)
+      pry (~> 0.10)
+    pry-rails (0.3.4)
+      pry (>= 0.9.10)
+    quiet_assets (1.1.0)
+      railties (>= 3.1, < 5.0)
+    rack (1.6.4)
+    rack-livereload (0.3.16)
+      rack
+    rack-test (0.6.3)
+      rack (>= 1.0)
+    rails (4.2.7.1)
+      actionmailer (= 4.2.7.1)
+      actionpack (= 4.2.7.1)
+      actionview (= 4.2.7.1)
+      activejob (= 4.2.7.1)
+      activemodel (= 4.2.7.1)
+      activerecord (= 4.2.7.1)
+      activesupport (= 4.2.7.1)
+      bundler (>= 1.3.0, < 2.0)
+      railties (= 4.2.7.1)
+      sprockets-rails
+    rails-deprecated_sanitizer (1.0.3)
+      activesupport (>= 4.2.0.alpha)
+    rails-dom-testing (1.0.7)
+      activesupport (>= 4.2.0.beta, < 5.0)
+      nokogiri (~> 1.6.0)
+      rails-deprecated_sanitizer (>= 1.0.1)
+    rails-html-sanitizer (1.0.3)
+      loofah (~> 2.0)
+    railties (4.2.7.1)
+      actionpack (= 4.2.7.1)
+      activesupport (= 4.2.7.1)
+      rake (>= 0.8.7)
+      thor (>= 0.18.1, < 2.0)
+    raindrops (0.17.0)
+    rake (11.2.2)
+    rb-fsevent (0.9.7)
+    rb-inotify (0.9.7)
+      ffi (>= 0.5.0)
+    ref (2.0.0)
+    representable (2.3.0)
+      uber (~> 0.0.7)
+    responders (2.3.0)
+      railties (>= 4.2.0, < 5.1)
+    rest-client (1.8.0)
+      http-cookie (>= 1.0.2, < 2.0)
+      mime-types (>= 1.16, < 3.0)
+      netrc (~> 0.7)
+    retriable (2.1.0)
+    rr (1.2.0)
+    rspec (3.5.0)
+      rspec-core (~> 3.5.0)
+      rspec-expectations (~> 3.5.0)
+      rspec-mocks (~> 3.5.0)
+    rspec-collection_matchers (1.1.2)
+      rspec-expectations (>= 2.99.0.beta1)
+    rspec-core (3.5.3)
+      rspec-support (~> 3.5.0)
+    rspec-expectations (3.5.0)
+      diff-lcs (>= 1.2.0, < 2.0)
+      rspec-support (~> 3.5.0)
+    rspec-html-matchers (0.8.0)
+      nokogiri (~> 1)
+      rspec (>= 3.0.0.a, < 4)
+    rspec-mocks (3.5.0)
+      diff-lcs (>= 1.2.0, < 2.0)
+      rspec-support (~> 3.5.0)
+    rspec-rails (3.5.2)
+      actionpack (>= 3.0)
+      activesupport (>= 3.0)
+      railties (>= 3.0)
+      rspec-core (~> 3.5.0)
+      rspec-expectations (~> 3.5.0)
+      rspec-mocks (~> 3.5.0)
+      rspec-support (~> 3.5.0)
+    rspec-support (3.5.0)
+    rturk (2.12.1)
+      erector
+      nokogiri
+      rest-client
+    ruby-growl (4.1)
+      uuid (~> 2.3, >= 2.3.5)
+    rufus-scheduler (3.0.9)
+      tzinfo
+    safe_yaml (1.0.4)
+    sass (3.4.22)
+    sass-rails (5.0.6)
+      railties (>= 4.0.0, < 6)
+      sass (~> 3.1)
+      sprockets (>= 2.8, < 4.0)
+      sprockets-rails (>= 2.0, < 4.0)
+      tilt (>= 1.1, < 3)
+    select2-rails (3.5.10)
+      thor (~> 0.14)
+    shellany (0.0.1)
+    shoulda-matchers (3.1.1)
+      activesupport (>= 4.0.0)
+    signet (0.7.3)
+      addressable (~> 2.3)
+      faraday (~> 0.9)
+      jwt (~> 1.5)
+      multi_json (~> 1.10)
+    simple-rss (1.3.1)
+    simple_oauth (0.3.1)
+    simplecov (0.9.2)
+      docile (~> 1.1.0)
+      multi_json (~> 1.0)
+      simplecov-html (~> 0.9.0)
+    simplecov-html (0.9.0)
+    slack-notifier (1.0.0)
+    slop (3.6.0)
+    spectrum-rails (1.6.2)
+      railties (>= 3.1)
+    spring (1.6.4)
+    spring-commands-rspec (1.0.4)
+      spring (>= 0.9.1)
+    sprockets (3.7.0)
+      concurrent-ruby (~> 1.0)
+      rack (> 1, < 3)
+    sprockets-rails (3.2.0)
+      actionpack (>= 4.0)
+      activesupport (>= 4.0)
+      sprockets (>= 3.0.0)
+    sshkit (1.11.2)
+      net-scp (>= 1.1.2)
+      net-ssh (>= 2.8.0)
+    string-scrub (0.1.1)
+    systemu (2.6.5)
+    term-ansicolor (1.3.2)
+      tins (~> 1.0)
+    therubyracer (0.12.2)
+      libv8 (~> 3.16.14.0)
+      ref
+    thor (0.19.1)
+    thread_safe (0.3.5)
+    tilt (2.0.5)
+    tins (1.12.0)
+    treetop (1.6.8)
+      polyglot (~> 0.3)
+    twilio-ruby (3.11.6)
+      builder (>= 2.1.2)
+      jwt (>= 0.1.2)
+      multi_json (>= 1.3.0)
+    twitter (5.14.0)
+      addressable (~> 2.3)
+      buftok (~> 0.2.0)
+      equalizer (~> 0.0.9)
+      faraday (~> 0.9.0)
+      http (~> 0.6.0)
+      http_parser.rb (~> 0.6.0)
+      json (~> 1.8)
+      memoizable (~> 0.4.0)
+      naught (~> 1.0)
+      simple_oauth (~> 0.3.0)
+    typhoeus (0.6.9)
+      ethon (>= 0.7.1)
+    tzinfo (1.2.2)
+      thread_safe (~> 0.1)
+    uber (0.0.15)
+    uglifier (2.7.2)
+      execjs (>= 0.3.0)
+      json (>= 1.8.0)
+    unf (0.1.4)
+      unf_ext
+    unf_ext (0.0.7.2)
+    unicorn (4.9.0)
+      kgio (~> 2.6)
+      rack
+      raindrops (~> 0.7)
+    uuid (2.3.8)
+      macaddr (~> 1.0)
+    vcr (3.0.3)
+    warden (1.2.6)
+      rack (>= 1.0)
+    webmock (1.17.4)
+      addressable (>= 2.2.7)
+      crack (>= 0.3.2)
+    websocket-driver (0.6.4)
+      websocket-extensions (>= 0.1.0)
+    websocket-extensions (0.1.2)
+    wunderground (1.2.0)
+      addressable
+      httparty (> 0.6.0)
+      json (> 1.4.0)
+    xmpp4r (0.5.6)
+    xpath (2.0.0)
+      nokogiri (~> 1.3)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  ace-rails-ap (~> 2.0.1)
+  aws-sdk-core (~> 2.2.15)
+  better_errors (~> 1.1)
+  binding_of_caller
+  bootstrap-kaminari-views (~> 0.0.3)
+  bundler (>= 1.5.0)
+  capistrano (~> 3.4.0)
+  capistrano-bundler (~> 1.1.4)
+  capistrano-rails (~> 1.1)
+  capybara-select2
+  coffee-rails (~> 4.1.1)
+  coveralls (~> 0.7.4)
+  daemons (~> 1.1.9)
+  database_cleaner (~> 1.5.3)
+  delayed_job (~> 4.1.0)
+  delayed_job_active_record!
+  delorean
+  devise (~> 3.5.4)
+  dotenv
+  dotenv-rails
+  dropbox-api
+  em-http-request (~> 1.1.2)
+  evernote_oauth
+  faraday (~> 0.9.0)
+  faraday_middleware!
+  feed-normalizer
+  ffi (>= 1.9.4)
+  font-awesome-sass (~> 4.3.2)
+  forecast_io (~> 2.0.0)
+  foreman (~> 0.63.0)
+  geokit (~> 1.8.4)
+  geokit-rails (~> 2.0.1)
+  google-api-client
+  guard (~> 2.13.0)
+  guard-livereload (~> 2.5.1)
+  guard-rspec (~> 4.6.4)
+  haversine
+  hipchat (~> 1.2.0)
+  httmultiparty (~> 0.3.16)
+  httparty (~> 0.13)
+  huginn_agent (~> 0.4.0)
+  hypdf (~> 1.0.10)
+  jquery-rails (~> 3.1.3)
+  json (~> 1.8.1)
+  jsonpathv2 (~> 0.0.8)
+  kaminari (~> 0.16.1)
+  kramdown (~> 1.3.3)
+  letter_opener_web
+  liquid (~> 3.0.3)
+  listen (~> 3.0.5)
+  mini_magick
+  mqtt
+  multi_xml
+  net-ftp-list (~> 3.2.8)
+  nokogiri (= 1.6.8)
+  omniauth
+  omniauth-37signals
+  omniauth-dropbox
+  omniauth-evernote
+  omniauth-tumblr
+  omniauth-twitter
+  omniauth-wunderlist!
+  pg (~> 0.18.3)
+  poltergeist
+  protected_attributes (~> 1.0.8)
+  pry-byebug
+  pry-rails
+  quiet_assets
+  rack (> 1.5.0)
+  rack-livereload (~> 0.3.16)
+  rails (= 4.2.7.1)
+  rr
+  rspec (~> 3.5)
+  rspec-collection_matchers (~> 1.1.0)
+  rspec-html-matchers (~> 0.7)
+  rspec-rails (~> 3.5.1)
+  rturk (~> 2.12.1)
+  ruby-growl (~> 4.1.0)
+  rufus-scheduler (~> 3.0.8)
+  sass-rails (~> 5.0.6)
+  select2-rails (~> 3.5.4)
+  shoulda-matchers
+  slack-notifier (~> 1.0.0)
+  spectrum-rails
+  spring (~> 1.6.3)
+  spring-commands-rspec (~> 1.0.4)
+  string-scrub
+  therubyracer (~> 0.12.2)
+  tumblr_client!
+  twilio-ruby (~> 3.11.5)
+  twitter (~> 5.14.0)
+  twitter-stream!
+  typhoeus (~> 0.6.3)
+  tzinfo (>= 1.2.0)
+  tzinfo-data
+  uglifier (~> 2.7.2)
+  unicorn (~> 4.9.0)
+  vcr
+  webmock (~> 1.17.4)
+  weibo_2!
+  wunderground (~> 1.2.0)
+  xmpp4r (~> 0.5.6)
+
+BUNDLED WITH
+   1.10.6
diff --git a/pkgs/applications/misc/huginn/default.nix b/pkgs/applications/misc/huginn/default.nix
new file mode 100644
index 000000000000..033e2aaf62fc
--- /dev/null
+++ b/pkgs/applications/misc/huginn/default.nix
@@ -0,0 +1,63 @@
+{ stdenv, lib, bundler, fetchFromGitHub, bundlerEnv, ruby, curl, postgresql }:
+let
+  env = bundlerEnv {
+    name = "huginn";
+    inherit ruby;
+    gemfile = ./Gemfile;
+    lockfile = ./Gemfile.lock;
+    gemset = ./gemset.nix;
+    meta = with lib; {
+      homepage = http://www.github.com/cantino/huginn;
+      platforms = platforms.linux;
+      maintainers = [ mog ];
+      license = licenses.mit;
+    };
+
+  };
+in
+stdenv.mkDerivation rec {
+  name = "huginn-${version}";
+  version = "2016-09-14";
+  src = fetchFromGitHub {
+    owner = "cantino";
+    repo = "huginn";
+    rev = "e44b524ab9aeecdcb10adb86eafb945ac8b91a94";
+    sha256 = "1xbj4akdy9cr2h4imzm03lnmnz99angknasyip5farx81jbilcw7";
+  };
+
+  patches = [
+    ./logfile.patch
+    ./tmpfile.patch
+  ];
+
+
+  buildInputs = [env ruby bundler curl postgresql ];
+
+  installPhase = ''
+    export LD_LIBRARY_PATH=${curl.out}/lib:${postgresql}/lib
+    RAILS_ENV=production APP_SECRET_TOKEN=REPLACE_ME_NOW! DATABASE_ADAPTER=nulldb HUGINN_STATE_PATH=tmp/ SKIP_STORAGE_VALIDATION=true bundle exec rake assets:precompile
+    cp -r public/assets $out/share/huginn/public/
+  '';
+
+  gemfile = ./Gemfile;
+  lockfile = ./Gemfile.lock;
+
+  buildPhase = ''
+    mkdir -p $out/share
+    cp -r . $out/share/huginn
+    cp ${gemfile} $out/share/huginn/Gemfile
+    cp ${lockfile} $out/share/huginn/Gemfile.lock
+#I dont know why these need to exist but what can i say
+    mkdir -p $out/share/huginn/tmp/
+    mkdir -p $out/share/huginn/tmp/cache
+    mkdir -p $out/share/huginn/tmp/pids
+    mkdir -p $out/share/huginn/tmp/sessions
+    mkdir -p $out/share/huginn/tmp/sockets
+  '';
+
+  passthru = {
+    inherit env;
+    inherit ruby;
+  };
+
+}
diff --git a/pkgs/applications/misc/huginn/gemset.nix b/pkgs/applications/misc/huginn/gemset.nix
new file mode 100644
index 000000000000..a549b9d71de5
--- /dev/null
+++ b/pkgs/applications/misc/huginn/gemset.nix
@@ -0,0 +1,1840 @@
+{
+  ace-rails-ap = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "082n12rkd9j7d89030nhmi4fx1gqaf13knps6cknsyvwix7fryvv";
+      type = "gem";
+    };
+    version = "2.0.1";
+  };
+  actionmailer = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0lw1pss1mrjm7x7qcg9pvxv55rz3d994yf3mwmlfg1y12fxq00n3";
+      type = "gem";
+    };
+    version = "4.2.7.1";
+  };
+  actionpack = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1ray5bvlmkimjax011zsw0mz9llfkqrfm7q1avjlp4i0kpcz8zlh";
+      type = "gem";
+    };
+    version = "4.2.7.1";
+  };
+  actionview = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "11m2x5nlbqrw79fh6h7m444lrka7wwy32b0dvgqg7ilbzih43k0c";
+      type = "gem";
+    };
+    version = "4.2.7.1";
+  };
+  activejob = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ish5wd8nvmj7f6x1i22aw5ycizy5n1z1c7f3kyxmqwhw7lb0gaz";
+      type = "gem";
+    };
+    version = "4.2.7.1";
+  };
+  activemodel = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0acz0mbmahsc9mn41275fpfnrqwig5k09m3xhz3455kv90fn79v5";
+      type = "gem";
+    };
+    version = "4.2.7.1";
+  };
+  activerecord = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1lk8l6i9p7qfl0pg261v5yph0w0sc0vysrdzc6bm5i5rxgi68flj";
+      type = "gem";
+    };
+    version = "4.2.7.1";
+  };
+  activesupport = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1gds12k7nxrcc09b727a458ndidy1nfcllj9x22jcaj7pppvq6r4";
+      type = "gem";
+    };
+    version = "4.2.7.1";
+  };
+  activerecord-nulldb-adapter = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1m8jlbzmwc1cx4fb54m9adw962anpz5cazbyirb4qs5brxma63fp";
+      type = "gem";
+    };
+    version = "0.3.3";
+  };
+  addressable = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0mpn7sbjl477h56gmxsjqb89r5s3w7vx5af994ssgc3iamvgzgvs";
+      type = "gem";
+    };
+    version = "2.4.0";
+  };
+  arel = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1a270mlajhrmpqbhxcqjqypnvgrq4pgixpv3w9gwp1wrrapnwrzk";
+      type = "gem";
+    };
+    version = "6.0.3";
+  };
+  aws-sdk-core = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1r3qwcafxichll928jrxwj0m7gfbnjr6vx7818yp3y41yaawjngb";
+      type = "gem";
+    };
+    version = "2.2.37";
+  };
+  bcrypt = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1d254sdhdj6mzak3fb5x3jam8b94pvl1srladvs53j05a89j5z50";
+      type = "gem";
+    };
+    version = "3.1.11";
+  };
+  better_errors = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "149fk5wyicl1jah233hjs3a5if3wysllj15j1yj0ap5slxhi98v5";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  binding_of_caller = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "15jg6dkaq2nzcd602d7ppqbdxw3aji961942w93crs6qw4n6h9yk";
+      type = "gem";
+    };
+    version = "0.7.2";
+  };
+  bootstrap-kaminari-views = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "17j28cs1z1lv31hv04dnhsscj526wz4mwr0b5vkwl6dbv57ynsxf";
+      type = "gem";
+    };
+    version = "0.0.5";
+  };
+  buftok = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1rzsy1vy50v55x9z0nivf23y0r9jkmq6i130xa75pq9i8qrn1mxs";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+  builder = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "14fii7ab8qszrvsvhz6z2z3i4dw0h41a62fjr2h1j8m41vbrmyv2";
+      type = "gem";
+    };
+    version = "3.2.2";
+  };
+  byebug = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "18sdnscwwm76i2kbcib2ckwfwpq8b1dbfr97gdcx3j1x547yqv9x";
+      type = "gem";
+    };
+    version = "9.0.5";
+  };
+  capistrano = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0f73w6gpml0ickmwky1cn6d8392q075zy10a323f3vmyvxyhr0jb";
+      type = "gem";
+    };
+    version = "3.4.1";
+  };
+  capistrano-bundler = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1f4iikm7pn0li2lj6p53wl0d6y7svn0h76z9c6c582mmwxa9c72p";
+      type = "gem";
+    };
+    version = "1.1.4";
+  };
+  capistrano-rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "12cfykpw9sr6i0h6p83rnmahfrmlzsw9mn1cmib5dr85jk5zx2h3";
+      type = "gem";
+    };
+    version = "1.1.7";
+  };
+  capybara = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1jkwz9wqgk4kckbc2q6jhvagillr2jyz7sibszmyjs2kyq68rkkj";
+      type = "gem";
+    };
+    version = "2.8.1";
+  };
+  capybara-select2 = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1cq8rqnpxxf4k6f3rnlb1dc0ipfkqhmi0nmsyiw4mifnql0swx1p";
+      type = "gem";
+    };
+    version = "1.0.1";
+  };
+  chronic = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1hrdkn4g8x7dlzxwb1rfgr8kw3bp4ywg5l4y4i9c2g5cwv62yvvn";
+      type = "gem";
+    };
+    version = "0.10.2";
+  };
+  cliver = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "096f4rj7virwvqxhkavy0v55rax10r4jqf8cymbvn4n631948xc7";
+      type = "gem";
+    };
+    version = "0.3.2";
+  };
+  coderay = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1x6z923iwr1hi04k6kz5a6llrixflz8h5sskl9mhaaxy9jx2x93r";
+      type = "gem";
+    };
+    version = "1.1.1";
+  };
+  coffee-rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1mv1kaw3z4ry6cm51w8pfrbby40gqwxanrqyqr0nvs8j1bscc1gw";
+      type = "gem";
+    };
+    version = "4.1.1";
+  };
+  coffee-script = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0rc7scyk7mnpfxqv5yy4y5q1hx3i7q3ahplcp4bq2g5r24g2izl2";
+      type = "gem";
+    };
+    version = "2.4.1";
+  };
+  coffee-script-source = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1k4fg39rrkl3bpgchfj94fbl9s4ysaz16w8dkqncf2vyf79l3qz0";
+      type = "gem";
+    };
+    version = "1.10.0";
+  };
+  concurrent-ruby = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1kb4sav7yli12pjr8lscv8z49g52a5xzpfg3z9h8clzw6z74qjsw";
+      type = "gem";
+    };
+    version = "1.0.2";
+  };
+  cookiejar = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0q0kmbks9l3hl0wdq744hzy97ssq9dvlzywyqv9k9y1p3qc9va2a";
+      type = "gem";
+    };
+    version = "0.3.3";
+  };
+  coveralls = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "09crmnrp307vlqk4598jn7ygfrr1l4hp4n8435zjrh98v0f8idgm";
+      type = "gem";
+    };
+    version = "0.7.12";
+  };
+  crack = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0abb0fvgw00akyik1zxnq7yv391va148151qxdghnzngv66bl62k";
+      type = "gem";
+    };
+    version = "0.4.3";
+  };
+  daemons = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1j1m64pirsldhic6x6sg4lcrmp1bs1ihpd49xm8m1b2rc1c3irzy";
+      type = "gem";
+    };
+    version = "1.1.9";
+  };
+  database_cleaner = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0fx6zmqznklmkbjl6f713jyl11d4g9q220rcl86m2jp82r8kfwjj";
+      type = "gem";
+    };
+    version = "1.5.3";
+  };
+  debug_inspector = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "109761g00dbrw5q0dfnbqg8blfm699z4jj70l4zrgf9mzn7ii50m";
+      type = "gem";
+    };
+    version = "0.0.2";
+  };
+  delayed_job = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1ifp0c58ff9jf6pnmnh8imbdyd21bmb22153nrizvig16jnbnadj";
+      type = "gem";
+    };
+    version = "4.1.2";
+  };
+  delayed_job_active_record = {
+    source = {
+      fetchSubmodules = false;
+      rev = "36f434c4fd660e8f11ce932be117e9c71dde7212";
+      sha256 = "0k9ph3nkjvck6a602m8c3as6yiklzx52ziq3apfc8x2d5s8xlq6s";
+      type = "git";
+      url = "git://github.com/collectiveidea/delayed_job_active_record.git";
+    };
+    version = "4.1.1";
+  };
+  delorean = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0k39ix0a9rf4fd05ncml4h9r29dzwgzdbhp01gp67baid6adxwf4";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  devise = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1gf0xsywsiphrw5y4y3c3ckavv9pzvkqsqs5y906gfzwxnykls33";
+      type = "gem";
+    };
+    version = "3.5.10";
+  };
+  diff-lcs = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1vf9civd41bnqi6brr5d9jifdw73j9khc6fkhfl1f8r9cpkdvlx1";
+      type = "gem";
+    };
+    version = "1.2.5";
+  };
+  docile = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0m8j31whq7bm5ljgmsrlfkiqvacrw6iz9wq10r3gwrv5785y8gjx";
+      type = "gem";
+    };
+    version = "1.1.5";
+  };
+  domain_name = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0rg7gvp45xmb5qz8ydp7ivw05hhplh6k7mbawrpvkysl2c77w5xx";
+      type = "gem";
+    };
+    version = "0.5.20160826";
+  };
+  dotenv = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1p6zz0xzb15vq8jphpw2fh6m4dianw7s76ci8vj9x3zxayrn4lfm";
+      type = "gem";
+    };
+    version = "2.1.1";
+  };
+  dotenv-rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "17s6c0yqaz01xd5wywjscbvv0pa3grak2lhwby91j84qm6h95vxz";
+      type = "gem";
+    };
+    version = "2.1.1";
+  };
+  dropbox-api = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0d488f276bqdijhdbj42x758ps71sris44wzsv4fx3iw29j7afjh";
+      type = "gem";
+    };
+    version = "0.4.2";
+  };
+  em-http-request = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "13rxmbi0fv91n4sg300v3i9iiwd0jxv0i6xd0sp81dx3jlx7kasx";
+      type = "gem";
+    };
+    version = "1.1.5";
+  };
+  em-socksify = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1wbbg48vnv4kgpdpxfmh3bjn2wv0g7gbpw5f7vccfbrrzvyq9fgg";
+      type = "gem";
+    };
+    version = "0.3.1";
+  };
+  em-websocket = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1bsw8vjz0z267j40nhbmrvfz7dvacq4p0pagvyp17jif6mj6v7n3";
+      type = "gem";
+    };
+    version = "0.5.1";
+  };
+  equalizer = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1kjmx3fygx8njxfrwcmn7clfhjhb6bvv3scy2lyyi0wqyi3brra4";
+      type = "gem";
+    };
+    version = "0.0.11";
+  };
+  erector = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0rv5l4wfx8737arxaknh4lhlf5pvmlbps7dbjc4vr35j36sfpz9i";
+      type = "gem";
+    };
+    version = "0.10.0";
+  };
+  erubis = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1fj827xqjs91yqsydf0zmfyw9p4l2jz5yikg3mppz6d7fi8kyrb3";
+      type = "gem";
+    };
+    version = "2.7.0";
+  };
+  ethon = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "074blimr19987sgyy4qi3c995n3h4vyd5i678xbk7zf98xmx45wf";
+      type = "gem";
+    };
+    version = "0.9.0";
+  };
+  eventmachine = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "17jr1caa3ggg696dd02g2zqzdjqj9x9q2nl7va82l36f7c5v6k4z";
+      type = "gem";
+    };
+    version = "1.0.9.1";
+  };
+  evernote-thrift = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1jckldzalyv8k9rsaa4a0bydacin8dnj6snssgwnkxkq392ps5h5";
+      type = "gem";
+    };
+    version = "1.25.2";
+  };
+  evernote_oauth = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "06i0lbx3s9rhc10nbbq52vggxm6jvmpq9f8y6nk4an7fq1z5673n";
+      type = "gem";
+    };
+    version = "0.2.3";
+  };
+  execjs = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1yz55sf2nd3l666ms6xr18sm2aggcvmb8qr3v53lr4rir32y1yp1";
+      type = "gem";
+    };
+    version = "2.7.0";
+  };
+  faraday = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1kplqkpn2s2yl3lxdf6h7sfldqvkbkpxwwxhyk7mdhjplb5faqh6";
+      type = "gem";
+    };
+    version = "0.9.2";
+  };
+  faraday_middleware = {
+    source = {
+      fetchSubmodules = false;
+      rev = "c5836ae55857272732b33eb0e0a98d60e995a376";
+      sha256 = "1fzfdz2hy90gd7kyxyz5dxyp4zmipr8gq4k43laqky561h3hir8m";
+      type = "git";
+      url = "git://github.com/lostisland/faraday_middleware.git";
+    };
+    version = "0.10.0";
+  };
+  feed-normalizer = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0xwdmdagyd5bv80q5rrma2rjavhw2mxmj4q20vh77ni3psvl0gnm";
+      type = "gem";
+    };
+    version = "1.5.2";
+  };
+  ffi = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1nkcrmxqr0vb1y4rwliclwlj2ajsi4ddpdx2gvzjy0xbkk5iqzfp";
+      type = "gem";
+    };
+    version = "1.9.14";
+  };
+  font-awesome-sass = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "16jp4ab7ymnj1mvy5w6hfd8c5vjhljz0v7qkx31nh21j97my5dz5";
+      type = "gem";
+    };
+    version = "4.3.2.1";
+  };
+  forecast_io = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "17mm6qlihgwy2gd3ndz1gy5v7191fk62zxswzhddvx87r9x3ijhv";
+      type = "gem";
+    };
+    version = "2.0.0";
+  };
+  foreman = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0yqyjix9jm4iwyc4f3wc32vxr28rpjcw1c9ni5brs4s2a24inzlk";
+      type = "gem";
+    };
+    version = "0.63.0";
+  };
+  formatador = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1gc26phrwlmlqrmz4bagq1wd5b7g64avpx0ghxr9xdxcvmlii0l0";
+      type = "gem";
+    };
+    version = "0.2.5";
+  };
+  geokit = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0f14qm7ax2xix2l10qhfy5hvknsl3zy79g3bjsciaj0dxgnqn74j";
+      type = "gem";
+    };
+    version = "1.8.5";
+  };
+  geokit-rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "19z2fa633k26rvcr6i6xs7sssvad8irkv6qpflh7np00p4zlkg1v";
+      type = "gem";
+    };
+    version = "2.0.1";
+  };
+  globalid = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "11plkgyl3w9k4y2scc1igvpgwyz4fnmsr63h2q4j8wkb48nlnhak";
+      type = "gem";
+    };
+    version = "0.3.7";
+  };
+  google-api-client = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "171x22p70zs3jpi2jfkwm66psqnnnlxjhpsk8rqng4d14rjzq8gg";
+      type = "gem";
+    };
+    version = "0.9.13";
+  };
+  googleauth = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1nzkg63s161c6jsia92c1jfwpayzbpwn588smd286idn07y0az2m";
+      type = "gem";
+    };
+    version = "0.5.1";
+  };
+  guard = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0p3ndfmi6sdw55c7j19pyb2ymlby1vyxlp0k47366im1vi70b7gf";
+      type = "gem";
+    };
+    version = "2.13.0";
+  };
+  guard-compat = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1zj6sr1k8w59mmi27rsii0v8xyy2rnsi09nqvwpgj1q10yq1mlis";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
+  guard-livereload = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0yd74gdbbv2yz2caqwpsavzw8d5fd5y446wp8rdjw8wan0yd6k8j";
+      type = "gem";
+    };
+    version = "2.5.2";
+  };
+  guard-rspec = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1hyz1k7x2rck0qj1yfm05gxigw9y8z5j6a8akyfwk1a73rygmw21";
+      type = "gem";
+    };
+    version = "4.6.5";
+  };
+  hashie = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0gy6a98ng8ndbz3xh6afx586v4mhbyw2973lbq8iyfyc2rvcmivp";
+      type = "gem";
+    };
+    version = "2.0.5";
+  };
+  haversine = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "022x5m508a30nag2vgl4vvjn9naf0i8gilxg8vz3fgwigfc2r8iv";
+      type = "gem";
+    };
+    version = "0.3.1";
+  };
+  hipchat = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "076jphfai4xzl5znbb256d8aqijx82an4zappjv3gxg5h9gc5cxk";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  hpricot = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1jn8x9ch79gqmnzgyz78kppavjh5lqx0y0r6frykga2b86rz9s6z";
+      type = "gem";
+    };
+    version = "0.8.6";
+  };
+  httmultiparty = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0v5wj3n9d6gk7427jfd876mbkhkwfnxzh46cf5bnxwpr7x0ga2sv";
+      type = "gem";
+    };
+    version = "0.3.16";
+  };
+  http = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0mg2mzg63gajk67ydijdkvc963d4yrjp5p0kcj77nxcrckpvc1m6";
+      type = "gem";
+    };
+    version = "0.6.4";
+  };
+  http-cookie = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0cz2fdkngs3jc5w32a6xcl511hy03a7zdiy988jk1sf3bf5v3hdw";
+      type = "gem";
+    };
+    version = "1.0.2";
+  };
+  "http_parser.rb" = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "15nidriy0v5yqfjsgsra51wmknxci2n2grliz78sf9pga3n0l7gi";
+      type = "gem";
+    };
+    version = "0.6.0";
+  };
+  httparty = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1msa213hclsv14ijh49i1wggf9avhnj2j4xr58m9jx6fixlbggw6";
+      type = "gem";
+    };
+    version = "0.14.0";
+  };
+  httpclient = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "00z8nnkr8rb939cicfk9lxgb24sizha212yhn5ilc8qhgilvzpvr";
+      type = "gem";
+    };
+    version = "2.8.2.3";
+  };
+  huginn_agent = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "08nhih546bqganw2s0qkvjqx1898l5v1sg1a4xmm9f1fd28445ks";
+      type = "gem";
+    };
+    version = "0.4.2";
+  };
+  hurley = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "14pfjabdnrf19g39sj8skk754pg42dk9qydwblyfyhbiyhqcsi3g";
+      type = "gem";
+    };
+    version = "0.2";
+  };
+  hypdf = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1rlqkgn2yfqn217a6gv8p25m3rplgdhn0295zn4wy2h7iy6vr78j";
+      type = "gem";
+    };
+    version = "1.0.13";
+  };
+  i18n = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1i5z1ykl8zhszsxcs8mzl8d0dxgs3ylz8qlzrw74jb0gplkx6758";
+      type = "gem";
+    };
+    version = "0.7.0";
+  };
+  jmespath = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "07w8ipjg59qavijq59hl82zs74jf3jsp7vxl9q3a2d0wpv5akz3y";
+      type = "gem";
+    };
+    version = "1.3.1";
+  };
+  jquery-rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0cmmsss2g2ip24wxavwj4dg6kg2x4dbq5izcxs4bqgdnp5xzc27r";
+      type = "gem";
+    };
+    version = "3.1.4";
+  };
+  json = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1nsby6ry8l9xg3yw4adlhk2pnc7i0h0rznvcss4vk3v74qg0k8lc";
+      type = "gem";
+    };
+    version = "1.8.3";
+  };
+  jsonpathv2 = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "09khm6hhb9fsaq9qcn4j0kcgf0b7fmfai236xbzhn1q48dr437c3";
+      type = "gem";
+    };
+    version = "0.0.8";
+  };
+  jwt = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0s5llb4mhpy0phzbrc4jd2jd2b91h1axy4bhci7g1bdz1w2m3a2i";
+      type = "gem";
+    };
+    version = "1.5.4";
+  };
+  kaminari = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "14vx3kgssl4lv2kn6grr5v2whsynx5rbl1j9aqiq8nc3d7j74l67";
+      type = "gem";
+    };
+    version = "0.16.3";
+  };
+  kgio = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1y6wl3vpp82rdv5g340zjgkmy6fny61wib7xylyg0d09k5f26118";
+      type = "gem";
+    };
+    version = "2.10.0";
+  };
+  kramdown = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "18lhsc922b6arzkf5vxqdzyp8xq18p08g8d63j4807305bc50njv";
+      type = "gem";
+    };
+    version = "1.3.3";
+  };
+  launchy = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "190lfbiy1vwxhbgn4nl4dcbzxvm049jwc158r2x7kq3g5khjrxa2";
+      type = "gem";
+    };
+    version = "2.4.3";
+  };
+  letter_opener = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1pcrdbxvp2x5six8fqn8gf09bn9rd3jga76ds205yph5m8fsda21";
+      type = "gem";
+    };
+    version = "1.4.1";
+  };
+  letter_opener_web = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "050x5cwqbxj2cydd2pzy9vfhmpgn1w6lfbwjaax1m1vpkn3xg9bv";
+      type = "gem";
+    };
+    version = "1.3.0";
+  };
+  libv8 = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1j5x22v7rqdk1047k0sz4k1xhf6hkdw6h1nl7xsw694hfjdb0vyx";
+      type = "gem";
+    };
+    version = "3.16.14.15";
+  };
+  liquid = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "033png37ym4jrjz5bi7zb4ic4yxacwvnllm1xxmrnr4swgyyygc2";
+      type = "gem";
+    };
+    version = "3.0.6";
+  };
+  listen = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1l0y7hbyfiwpvk172r28hsdqsifq1ls39hsfmzi1vy4ll0smd14i";
+      type = "gem";
+    };
+    version = "3.0.8";
+  };
+  little-plugger = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1frilv82dyxnlg8k1jhrvyd73l6k17mxc5vwxx080r4x1p04gwym";
+      type = "gem";
+    };
+    version = "1.1.4";
+  };
+  logging = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1agk0dv5lxn0qpnxadi6dvg36pc0x5fsrmzhw4sc91x52mjc381l";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  loofah = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "109ps521p0sr3kgc460d58b4pr1z4mqggan2jbsf0aajy9s6xis8";
+      type = "gem";
+    };
+    version = "2.0.3";
+  };
+  lumberjack = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ily8j83q959w19zb7qm6m7y53sdj9afxj4x6mn2adl4i7vpdsv4";
+      type = "gem";
+    };
+    version = "1.0.10";
+  };
+  macaddr = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1clii8mvhmh5lmnm95ljnjygyiyhdpja85c5vy487rhxn52scn0b";
+      type = "gem";
+    };
+    version = "1.7.1";
+  };
+  mail = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0c9vqfy0na9b5096i5i4qvrvhwamjnmajhgqi3kdsdfl8l6agmkp";
+      type = "gem";
+    };
+    version = "2.6.4";
+  };
+  memoist = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0yd3rd7bnbhn9n47qlhcii5z89liabdjhy3is3h6gq77gyfk4f5q";
+      type = "gem";
+    };
+    version = "0.15.0";
+  };
+  memoizable = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0v42bvghsvfpzybfazl14qhkrjvx0xlmxz0wwqc960ga1wld5x5c";
+      type = "gem";
+    };
+    version = "0.4.2";
+  };
+  method_source = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1g5i4w0dmlhzd18dijlqw5gk27bv6dj2kziqzrzb7mpgxgsd1sf2";
+      type = "gem";
+    };
+    version = "0.8.2";
+  };
+  mime-types = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "06lnv0w9j45llai5qhvc1m7w409j5lhnssdzkvv6yw49d632jxkz";
+      type = "gem";
+    };
+    version = "2.99.2";
+  };
+  mimemagic = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "00ibc1mhvdfyfyl103xwb45621nwyqxf124cni5hyfhag0fn1c3q";
+      type = "gem";
+    };
+    version = "0.3.2";
+  };
+  mini_magick = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1a59k5l29vj060yscaqk370rg5vyr132kbw6x3zar7khzjqjqd8p";
+      type = "gem";
+    };
+    version = "4.5.1";
+  };
+  mini_portile2 = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1y25adxb1hgg1wb2rn20g3vl07qziq6fz364jc5694611zz863hb";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  minitest = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1gfzf7112vffcwamfny06pz4wr16xdihz666m1s47v077560nrll";
+      type = "gem";
+    };
+    version = "5.9.0";
+  };
+  mqtt = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0d9zm6ixq6kabnp7rpxkk943izclnly816adbnlv09h4b5ca9qh2";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
+  multi_json = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1wpc23ls6v2xbk3l1qncsbz16npvmw8p0b38l8czdzri18mp51xk";
+      type = "gem";
+    };
+    version = "1.12.1";
+  };
+  multi_xml = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0i8r7dsz4z79z3j023l8swan7qpbgxbwwz11g38y2vjqjk16v4q8";
+      type = "gem";
+    };
+    version = "0.5.5";
+  };
+  multipart-post = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "09k0b3cybqilk1gwrwwain95rdypixb2q9w65gd44gfzsd84xi1x";
+      type = "gem";
+    };
+    version = "2.0.0";
+  };
+  naught = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1wwjx35zgbc0nplp8a866iafk4zsrbhwwz4pav5gydr2wm26nksg";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  nenv = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0r97jzknll9bhd8yyg2bngnnkj8rjhal667n7d32h8h7ny7nvpnr";
+      type = "gem";
+    };
+    version = "0.3.0";
+  };
+  net-ftp-list = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1ailibfcbfs32378msnlf945p0wzrqdj9nxy19s93xgh00v4qy07";
+      type = "gem";
+    };
+    version = "3.2.9";
+  };
+  net-scp = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0b0jqrcsp4bbi4n4mzyf70cp2ysyp6x07j8k8cqgxnvb4i3a134j";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
+  net-ssh = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "11djaq0h3bzzy61dca3l84rrs91702hha4vgg387gviipgz7f3yy";
+      type = "gem";
+    };
+    version = "3.2.0";
+  };
+  netrc = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0gzfmcywp1da8nzfqsql2zqi648mfnx6qwkig3cv36n9m0yy676y";
+      type = "gem";
+    };
+    version = "0.11.0";
+  };
+  nokogiri = {
+    dependencies = ["mini_portile2" "pkg-config"];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "17pjhvm4yigriizxbbpx266nnh6nckdm33m3j4ws9dcg99daz91p";
+      type = "gem";
+    };
+    version = "1.6.8";
+  };
+  notiffany = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0x838fa5il0dd9zbm3lxkpbfxcf5fxv9556mayc2mxsdl5ghv8nx";
+      type = "gem";
+    };
+    version = "0.1.1";
+  };
+  oauth = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1awhy8ddhixch44y68lail3h1d214rnl3y1yzk0msq5g4z2l62ky";
+      type = "gem";
+    };
+    version = "0.5.1";
+  };
+  oauth2 = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1bqjsyd4nqvgybg39bw0xyqy6qb46mawfcdgmgrsq3j0mki1jdn7";
+      type = "gem";
+    };
+    version = "0.9.4";
+  };
+  omniauth = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0vsqxgzkcfi10b7k6vpv3shmlphbs8grc29hznwl9s0i16n8962p";
+      type = "gem";
+    };
+    version = "1.3.1";
+  };
+  omniauth-37signals = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0qs1w8j4l3864bm40d4g5igvnash0i2ldi16qsl95hyjd26k8f2c";
+      type = "gem";
+    };
+    version = "1.0.5";
+  };
+  omniauth-dropbox = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1mjmgavkc539h2ih06i84qjdkhsnk23i744c9qs13q8cddxd0h1h";
+      type = "gem";
+    };
+    version = "0.2.0";
+  };
+  omniauth-evernote = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ywpwc187dwlh7270b15y2kl4pn3f3n2m9ycvphp3kkw19q3vdwv";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
+  omniauth-oauth = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1n5vk4by7hkyc09d9blrw2argry5awpw4gbw1l4n2s9b3j4qz037";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  omniauth-oauth2 = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "09jjwzh4iwsjia0lx6pw9pxqz14kr5dz510q9mqrj637f7lkkywq";
+      type = "gem";
+    };
+    version = "1.1.2";
+  };
+  omniauth-tumblr = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "10ncmfym4l6k6aqp402g7mqxahbggcj5xkpsjxgngs746s82y97w";
+      type = "gem";
+    };
+    version = "1.2";
+  };
+  omniauth-twitter = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1hqjpb1zx0pp3s12c83pkpk4kkx41f001jc5n8qz0h3wll0ld833";
+      type = "gem";
+    };
+    version = "1.2.1";
+  };
+  omniauth-wunderlist = {
+    source = {
+      fetchSubmodules = false;
+      rev = "d0910d0396107b9302aa1bc50e74bb140990ccb8";
+      sha256 = "14v64lzl2fxrfsvpz5amyisw7vqzhzr6bgpm4gxlm7g0y4qbdha0";
+      type = "git";
+      url = "git://github.com/wunderlist/omniauth-wunderlist.git";
+    };
+    version = "0.0.1";
+  };
+  orm_adapter = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1fg9jpjlzf5y49qs9mlpdrgs5rpcyihq1s4k79nv9js0spjhnpda";
+      type = "gem";
+    };
+    version = "0.5.0";
+  };
+  os = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1llv8w3g2jwggdxr5a5cjkrnbbfnvai3vxacxxc0fy84xmz3hymz";
+      type = "gem";
+    };
+    version = "0.9.6";
+  };
+  pg = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "07dv4ma9xd75xpsnnwwg1yrpwpji7ydy0q1d9dl0yfqbzpidrw32";
+      type = "gem";
+    };
+    version = "0.18.4";
+  };
+  pkg-config = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0lljiqnm0b4z6iy87lzapwrdfa6ps63x2z5zbs038iig8dqx2g0z";
+      type = "gem";
+    };
+    version = "1.1.7";
+  };
+  poltergeist = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1rhj9i6q07sb9bpn1cnjrisysv0f6k1nn9sh2pjdfi4rw6634yd8";
+      type = "gem";
+    };
+    version = "1.10.0";
+  };
+  polyglot = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1bqnxwyip623d8pr29rg6m8r0hdg08fpr2yb74f46rn1wgsnxmjr";
+      type = "gem";
+    };
+    version = "0.3.5";
+  };
+  pry = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "05xbzyin63aj2prrv8fbq2d5df2mid93m81hz5bvf2v4hnzs42ar";
+      type = "gem";
+    };
+    version = "0.10.4";
+  };
+  pry-byebug = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0pvc94kgxd33p6iz41ghyadq8zfbjhkk07nvz2mbh3yhrc8w7gmw";
+      type = "gem";
+    };
+    version = "3.4.0";
+  };
+  pry-rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0a2iinvabis2xmv0z7z7jmh7bbkkngxj2qixfdg5m6qj9x8k1kx6";
+      type = "gem";
+    };
+    version = "0.3.4";
+  };
+  quiet_assets = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0qsd4msqv3dzaamdpi4a8p0ky81kgdxjdyg6wi5zw62xicsmikap";
+      type = "gem";
+    };
+    version = "1.1.0";
+  };
+  rack = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "09bs295yq6csjnkzj7ncj50i6chfxrhmzg1pk6p0vd2lb9ac8pj5";
+      type = "gem";
+    };
+    version = "1.6.4";
+  };
+  rack-livereload = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "053cv8via3prgkmqq9s0z8dlf9k4dr3pa76xvgknp7qarlk5h7ap";
+      type = "gem";
+    };
+    version = "0.3.16";
+  };
+  rack-test = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0h6x5jq24makgv2fq5qqgjlrk74dxfy62jif9blk43llw8ib2q7z";
+      type = "gem";
+    };
+    version = "0.6.3";
+  };
+  rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1avd16ir7qx23dcnz1b3cafq1lja6rq0w222bs658p9n33rbw54l";
+      type = "gem";
+    };
+    version = "4.2.7.1";
+  };
+  rails-deprecated_sanitizer = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0qxymchzdxww8bjsxj05kbf86hsmrjx40r41ksj0xsixr2gmhbbj";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  rails-dom-testing = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1v8jl6803mbqpxh4hn0szj081q1a3ap0nb8ni0qswi7z4la844v8";
+      type = "gem";
+    };
+    version = "1.0.7";
+  };
+  rails-html-sanitizer = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "138fd86kv073zqfx0xifm646w6bgw2lr8snk16lknrrfrss8xnm7";
+      type = "gem";
+    };
+    version = "1.0.3";
+  };
+  railties = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "04rz7cn64zzvq7lnhc9zqmaqmqkq84q25v0ym9lcw75j1cj1mrq4";
+      type = "gem";
+    };
+    version = "4.2.7.1";
+  };
+  raindrops = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1syj5gdrgwzdqzc3p1bqg1wv6gn16s2iq8304mrglzhi7cyja73q";
+      type = "gem";
+    };
+    version = "0.17.0";
+  };
+  rake = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0m7fk7n0q459b1866cpq0gyz6904srhajrag0ybpdyl5sw4c2xff";
+      type = "gem";
+    };
+    version = "11.2.2";
+  };
+  rb-fsevent = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1xlkflgxngwkd4nyybccgd1japrba4v3kwnp00alikj404clqx4v";
+      type = "gem";
+    };
+    version = "0.9.7";
+  };
+  rb-inotify = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1yfcp3065n08balljmxn0qzwhdbwwxn2h9z89wmydyfj2gq1p71d";
+      type = "gem";
+    };
+    version = "0.9.7";
+  };
+  ref = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "04p4pq4sikly7pvn30dc7v5x2m7fqbfwijci4z1y6a1ilwxzrjii";
+      type = "gem";
+    };
+    version = "2.0.0";
+  };
+  representable = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1749dlb46da8h1yhqkkvwx8frgd5i20f9ix4min8wc6qlks8pp4k";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
+  responders = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "16h343srb6msivc2mpm1dbihsmniwvyc9jk3g4ip08g9fpmxfc2i";
+      type = "gem";
+    };
+    version = "2.3.0";
+  };
+  rest-client = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1m8z0c4yf6w47iqz6j2p7x1ip4qnnzvhdph9d5fgx081cvjly3p7";
+      type = "gem";
+    };
+    version = "1.8.0";
+  };
+  retriable = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1123kqmy3yk7k3vidvcwa46lknmhilv8axpaiag1wifa576hkqy1";
+      type = "gem";
+    };
+    version = "2.1.0";
+  };
+  rr = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0b05ycaw17wbxzycv1wvzklpqjnmi0dqy01igcl5jfmy1ydky66r";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  rspec = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "16g3mmih999f0b6vcz2c3qsc7ks5zy4lj1rzjh8hf6wk531nvc6s";
+      type = "gem";
+    };
+    version = "3.5.0";
+  };
+  rspec-collection_matchers = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1z74ch9lwqc52d23cfg42zs0h419786a3b45gxbdai47h78h80mp";
+      type = "gem";
+    };
+    version = "1.1.2";
+  };
+  rspec-core = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "03jjic15xapaq673539l44ffqydja695zi1q8vcby8py54x266j7";
+      type = "gem";
+    };
+    version = "3.5.3";
+  };
+  rspec-expectations = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0bbqfrb1x8gmwf8x2xhhwvvlhwbbafq4isbvlibxi6jk602f09gs";
+      type = "gem";
+    };
+    version = "3.5.0";
+  };
+  rspec-html-matchers = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1qnf17za1cxh4najrqgqhvzxmkrs3mkfidh7a5jv4w8i3aacd23i";
+      type = "gem";
+    };
+    version = "0.8.0";
+  };
+  rspec-mocks = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0nl3ksivh9wwrjjd47z5dggrwx40v6gpb3a0gzbp1gs06a5dmk24";
+      type = "gem";
+    };
+    version = "3.5.0";
+  };
+  rspec-rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0wfaj7sipiydml27y0qld303fzbj2d5a6qdpnabh41z3488vwkjm";
+      type = "gem";
+    };
+    version = "3.5.2";
+  };
+  rspec-support = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "10vf3k3d472y573mag2kzfsfrf6rv355s13kadnpryk8d36yq5r0";
+      type = "gem";
+    };
+    version = "3.5.0";
+  };
+  rturk = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0mbdic5y0y4knjbib9dngyff72p1rblnirl7wphcpz5f3c7amff2";
+      type = "gem";
+    };
+    version = "2.12.1";
+  };
+  ruby-growl = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "09jw4yvigp4rx7qy6ni9njvlm4wnyz4f6z6ngzac5qi3sshspzd0";
+      type = "gem";
+    };
+    version = "4.1";
+  };
+  rufus-scheduler = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "08vcqq736h7h7fa0h6sqmvy9ngs2ky0fwlb4i28d9kd1rrwln93w";
+      type = "gem";
+    };
+    version = "3.0.9";
+  };
+  safe_yaml = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1hly915584hyi9q9vgd968x2nsi5yag9jyf5kq60lwzi5scr7094";
+      type = "gem";
+    };
+    version = "1.0.4";
+  };
+  sass = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0dkj6v26fkg1g0majqswwmhxva7cd6p3psrhdlx93qal72dssywy";
+      type = "gem";
+    };
+    version = "3.4.22";
+  };
+  sass-rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0iji20hb8crncz14piss1b29bfb6l89sz3ai5fny3iw39vnxkdcb";
+      type = "gem";
+    };
+    version = "5.0.6";
+  };
+  select2-rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0lgja3nr97bapx8m79d95wphw25di3igqcqmrrcrx6cij6z6mmsl";
+      type = "gem";
+    };
+    version = "3.5.10";
+  };
+  shellany = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1ryyzrj1kxmnpdzhlv4ys3dnl2r5r3d2rs2jwzbnd1v96a8pl4hf";
+      type = "gem";
+    };
+    version = "0.0.1";
+  };
+  shoulda-matchers = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1cf6d2d9br82vylr9p362yk9cfrd14jz8v77n0yb0lbcxdbk7xzq";
+      type = "gem";
+    };
+    version = "3.1.1";
+  };
+  signet = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "149668991xqibvm8kvl10kzy891yd6f994b4gwlx6c3vl24v5jq6";
+      type = "gem";
+    };
+    version = "0.7.3";
+  };
+  simple-rss = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0lsvvgswxav8vl7fsx7wwq22w2hrmfqrfw90apw5nll956pwq62p";
+      type = "gem";
+    };
+    version = "1.3.1";
+  };
+  simple_oauth = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0dw9ii6m7wckml100xhjc6vxpjcry174lbi9jz5v7ibjr3i94y8l";
+      type = "gem";
+    };
+    version = "0.3.1";
+  };
+  simplecov = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1a3wy9zlmfwl3f47cibnxyxrgfz16y6fmy0dj1vyidzyys4mvy12";
+      type = "gem";
+    };
+    version = "0.9.2";
+  };
+  simplecov-html = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0jv9pmpaxihrcsgcf6mgl3qg7rhf9scl5l2k67d768w9cz63xgvc";
+      type = "gem";
+    };
+    version = "0.9.0";
+  };
+  slack-notifier = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0v4kd0l83shmk17qb35lighxjq9j7g3slnkrsyiy36kaqcfrjm97";
+      type = "gem";
+    };
+    version = "1.0.0";
+  };
+  slop = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "00w8g3j7k7kl8ri2cf1m58ckxk8rn350gp4chfscmgv6pq1spk3n";
+      type = "gem";
+    };
+    version = "3.6.0";
+  };
+  spectrum-rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1hqr7jbi3al26babdykrjqznjy6fxfga2875sgxla42k8mswm9fk";
+      type = "gem";
+    };
+    version = "1.6.2";
+  };
+  spring = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "19zyd84f9vjsb26gf1ilqxlnygaf01fakrryggi13c8rvs2iqygx";
+      type = "gem";
+    };
+    version = "1.6.4";
+  };
+  spring-commands-rspec = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0b0svpq3md1pjz5drpa5pxwg8nk48wrshq8lckim4x3nli7ya0k2";
+      type = "gem";
+    };
+    version = "1.0.4";
+  };
+  sprockets = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0jzsfiladswnzbrwqfiaj1xip68y58rwx0lpmj907vvq47k87gj1";
+      type = "gem";
+    };
+    version = "3.7.0";
+  };
+  sprockets-rails = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1zr9vk2vn44wcn4265hhnnnsciwlmqzqc6bnx78if1xcssxj6x44";
+      type = "gem";
+    };
+    version = "3.2.0";
+  };
+  sshkit = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "09f1py1dc49zddmbmgaqad0a0q8r87jva2yqwa9nc08wgklfn331";
+      type = "gem";
+    };
+    version = "1.11.2";
+  };
+  string-scrub = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "08n29ggrbg772nd8bzvfxavs8ci3b673qr3dbbysn4d3aqznisn2";
+      type = "gem";
+    };
+    version = "0.1.1";
+  };
+  systemu = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0gmkbakhfci5wnmbfx5i54f25j9zsvbw858yg3jjhfs5n4ad1xq1";
+      type = "gem";
+    };
+    version = "2.6.5";
+  };
+  term-ansicolor = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0ydbbyjmk5p7fsi55ffnkq79jnfqx65c3nj8d9rpgl6sw85ahyys";
+      type = "gem";
+    };
+    version = "1.3.2";
+  };
+  therubyracer = {
+    dependencies = [ "libv8" ];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0x93jrl0ac5r0pfqnbv228mikgqxcvdy3rgkl322k1cssr1yvhid";
+      type = "gem";
+    };
+    version = "0.12.2";
+  };
+  thor = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "08p5gx18yrbnwc6xc0mxvsfaxzgy2y9i78xq7ds0qmdm67q39y4z";
+      type = "gem";
+    };
+    version = "0.19.1";
+  };
+  thread_safe = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1hq46wqsyylx5afkp6jmcihdpv4ynzzq9ygb6z2pb1cbz5js0gcr";
+      type = "gem";
+    };
+    version = "0.3.5";
+  };
+  tilt = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0lgk8bfx24959yq1cn55php3321wddw947mgj07bxfnwyipy9hqf";
+      type = "gem";
+    };
+    version = "2.0.5";
+  };
+  tins = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0yfa5niibbx4z44cjffn4m09drx1qpdgcinykb6k4pdid8w79n7i";
+      type = "gem";
+    };
+    version = "1.12.0";
+  };
+  treetop = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1kx3qqdbdk5sy44cyinfx2jxr4w9z3qb17f7wicqa2kshbrvnp1q";
+      type = "gem";
+    };
+    version = "1.6.8";
+  };
+  tumblr_client = {
+    source = {
+      fetchSubmodules = false;
+      rev = "d7647bae2bafd557a8671ae8e60d1a30aed81bcd";
+      sha256 = "073jy5ch0vphlwwa2rls459qamin09y8byn1h1qv8mv1grhkar17";
+      type = "git";
+      url = "git://github.com/tumblr/tumblr_client.git";
+    };
+    version = "0.8.5";
+  };
+  twilio-ruby = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1rrrcnarix5xpgjjm8rq9fmn5z7dzqdiqllrlm2r3lx269lxx0am";
+      type = "gem";
+    };
+    version = "3.11.6";
+  };
+  twitter = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0vx7x3fmwgk3axqyw9hyf6yh99kx3ssdy14w2686hz7c4v3qwlc5";
+      type = "gem";
+    };
+    version = "5.14.0";
+  };
+  twitter-stream = {
+    source = {
+      fetchSubmodules = false;
+      rev = "f7e7edb0bae013bffabf3598e7147773d9fd370f";
+      sha256 = "0aclyja339kq2zm17rg82adl4frr751ax20ncxdrmw6pmrivvgda";
+      type = "git";
+      url = "git://github.com/cantino/twitter-stream.git";
+    };
+    version = "0.1.15";
+  };
+  typhoeus = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1j4l2zwx821hzsfqskcq47xpk6b7yzl30mhzmdrfrsrhsigmayar";
+      type = "gem";
+    };
+    version = "0.6.9";
+  };
+  tzinfo = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1c01p3kg6xvy1cgjnzdfq45fggbwish8krd0h864jvbpybyx7cgx";
+      type = "gem";
+    };
+    version = "1.2.2";
+  };
+  uber = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1svrg7mpxzzyjpl1kpfvimlbnl1mz7a11fw84frnf0rdgzf5gdq1";
+      type = "gem";
+    };
+    version = "0.0.15";
+  };
+  uglifier = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0mzs64z3m1b98rh6ssxpqfz9sc87f6ml6906b0m57vydzfgrh1cz";
+      type = "gem";
+    };
+    version = "2.7.2";
+  };
+  unf = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0bh2cf73i2ffh4fcpdn9ir4mhq8zi50ik0zqa1braahzadx536a9";
+      type = "gem";
+    };
+    version = "0.1.4";
+  };
+  unf_ext = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "04d13bp6lyg695x94whjwsmzc2ms72d94vx861nx1y40k3817yp8";
+      type = "gem";
+    };
+    version = "0.0.7.2";
+  };
+  unicorn = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "02xgk7gajnp8zqd2wvk1hbbwz7czlbpk29ahs9ph0jprsssnzzrv";
+      type = "gem";
+    };
+    version = "4.9.0";
+  };
+  uuid = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0gr2mxg27l380wpiy66mgv9wq02myj6m4gmp6c4g1vsbzkh0213v";
+      type = "gem";
+    };
+    version = "2.3.8";
+  };
+  vcr = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1y19gb8vz1rbhx1qhim6kpp0fzksqhd7grb50hmrbjx5h4hc3y0y";
+      type = "gem";
+    };
+    version = "3.0.3";
+  };
+  warden = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "04gpmnvkp312wxmsvvbq834iyab58vjmh6w4x4qpgh4p1lzkiq1l";
+      type = "gem";
+    };
+    version = "1.2.6";
+  };
+  webmock = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0j31ma08bvxxgrz5812i4zvp0xm35h788xn73xh875cil8ys83wh";
+      type = "gem";
+    };
+    version = "1.17.4";
+  };
+  websocket-driver = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1m37q24mxykvixcj8sv0jz7y2a88spysxg5rp4zf4p1q7mbblshy";
+      type = "gem";
+    };
+    version = "0.6.4";
+  };
+  websocket-extensions = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "07qnsafl6203a2zclxl20hy4jq11c471cgvd0bj5r9fx1qqw06br";
+      type = "gem";
+    };
+    version = "0.1.2";
+  };
+  weibo_2 = {
+    source = {
+      fetchSubmodules = false;
+      rev = "00e57d29d8252126014b038cd738b02e05e4cfc5";
+      sha256 = "1v6b51r4499cfa7frivmhkbyh2pv19m8ylh95dgi9ygdiyccsp19";
+      type = "git";
+      url = "git://github.com/cantino/weibo_2.git";
+    };
+    version = "0.1.7";
+  };
+  wunderground = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1fzcfj22k6cr401yfcp1iz99mpgw1g52x1pzgs2fj9yx7cwaplb6";
+      type = "gem";
+    };
+    version = "1.2.0";
+  };
+  xmpp4r = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "15ls2yqjvflxrc8chv5pcdh2p1p9fjsky74yc8y7wvw90wz0izrb";
+      type = "gem";
+    };
+    version = "0.5.6";
+  };
+  xpath = {
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "04kcr127l34p7221z13blyl0dvh0bmxwx326j72idayri36a394w";
+      type = "gem";
+    };
+    version = "2.0.0";
+  };
+}
diff --git a/pkgs/applications/misc/huginn/logfile.patch b/pkgs/applications/misc/huginn/logfile.patch
new file mode 100644
index 000000000000..8d3682d08099
--- /dev/null
+++ b/pkgs/applications/misc/huginn/logfile.patch
@@ -0,0 +1,25 @@
+From 3dc3b5b45d7392426c3d57b598a58b0f879bff07 Mon Sep 17 00:00:00 2001
+From: Matthew O'Gorman <mog@rldn.net>
+Date: Fri, 9 Sep 2016 19:12:23 -0400
+Subject: [PATCH] this is to get this off my back
+
+---
+ config/environments/production.rb | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/config/environments/production.rb b/config/environments/production.rb
+index cae4775..273782d 100644
+--- a/config/environments/production.rb
++++ b/config/environments/production.rb
+@@ -51,7 +51,7 @@ Huginn::Application.configure do
+ 
+   # Use a different logger for distributed setups
+   # config.logger = ActiveSupport::TaggedLogging.new(SyslogLogger.new)
+-
++  config.logger = ActiveSupport::Logger.new(ENV["HUGINN_LOG_PATH"])
+   # Use a different cache store in production
+   # config.cache_store = :mem_cache_store
+ 
+-- 
+2.9.3
+
diff --git a/pkgs/applications/misc/huginn/tmpfile.patch b/pkgs/applications/misc/huginn/tmpfile.patch
new file mode 100644
index 000000000000..aeca1679302e
--- /dev/null
+++ b/pkgs/applications/misc/huginn/tmpfile.patch
@@ -0,0 +1,25 @@
+From 489ee401c29793b71ba579ed5a17a44917d917ad Mon Sep 17 00:00:00 2001
+From: Matthew O'Gorman <mog@rldn.net>
+Date: Fri, 9 Sep 2016 19:45:10 -0400
+Subject: [PATCH 2/2] thanks for the fish
+
+---
+ config/environments/production.rb | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/config/environments/production.rb b/config/environments/production.rb
+index 273782d..ccce557 100644
+--- a/config/environments/production.rb
++++ b/config/environments/production.rb
+@@ -54,7 +54,7 @@ Huginn::Application.configure do
+   config.logger = ActiveSupport::Logger.new(ENV["HUGINN_LOG_PATH"])
+   # Use a different cache store in production
+   # config.cache_store = :mem_cache_store
+-
++  config.cache_store = :file_store, ENV['HUGINN_STATE_PATH'] + '/tmp'
+   # Enable serving of images, stylesheets, and JavaScripts from an asset server
+   if ENV['ASSET_HOST'].present?
+     config.action_controller.asset_host = ENV['ASSET_HOST']
+-- 
+2.9.3
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1261c3dce732..d80ef674086a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2076,6 +2076,10 @@ in
 
   hubicfuse = callPackage ../tools/filesystems/hubicfuse { };
 
+  huginn = callPackage ../applications/misc/huginn {
+    ruby = ruby_2_3;
+  };
+
   hwinfo = callPackage ../tools/system/hwinfo { };
 
   i2c-tools = callPackage ../os-specific/linux/i2c-tools { };
