From: "Julien Moutinho" <julm+nix@autogeree.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] redmine: add selectable plugin support at the cost of reproducibility.
Date: Sun, 07 Oct 2018 17:02:16 +0000
Message-ID: <48012.patch.19f7157e6b58@nixpkgs.nixlore.dev>
In-Reply-To: <48012@nixpkgs.nixlore.dev>
References: <48012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48012/commits/19f7157e6b58529cadb8d3dc0a11ef62a99c7281
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/redmine.nix       | 189 ++++---
 .../version-management/redmine/Gemfile        |  54 +-
 .../version-management/redmine/Gemfile.lock   | 162 ------
 .../version-management/redmine/default.nix    | 124 +++--
 .../version-management/redmine/gemset.nix     | 472 ------------------
 .../version-management/redmine/plugins.nix    | 124 +++++
 pkgs/top-level/all-packages.nix               |   6 +
 7 files changed, 346 insertions(+), 785 deletions(-)
 delete mode 100644 pkgs/applications/version-management/redmine/Gemfile.lock
 delete mode 100644 pkgs/applications/version-management/redmine/gemset.nix
 create mode 100644 pkgs/applications/version-management/redmine/plugins.nix

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index f763ba21d0b2..4424a6c49e3e 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -5,28 +5,26 @@ with lib;
 let
   cfg = config.services.redmine;
 
-  bundle = "${pkgs.redmine}/share/redmine/bin/bundle";
-
-  databaseYml = pkgs.writeText "database.yml" ''
-    production:
-      adapter: ${cfg.database.type}
-      database: ${cfg.database.name}
-      host: ${cfg.database.host}
-      port: ${toString cfg.database.port}
-      username: ${cfg.database.user}
-      password: #dbpass#
-  '';
-
-  configurationYml = pkgs.writeText "configuration.yml" ''
-    default:
-      scm_subversion_command: ${pkgs.subversion}/bin/svn
-      scm_mercurial_command: ${pkgs.mercurial}/bin/hg
-      scm_git_command: ${pkgs.gitAndTools.git}/bin/git
-      scm_cvs_command: ${pkgs.cvs}/bin/cvs
-      scm_bazaar_command: ${pkgs.bazaar}/bin/bzr
-      scm_darcs_command: ${pkgs.darcs}/bin/darcs
-
-    ${cfg.extraConfig}
+  bundle = pkgs.writeShellScriptBin "bundle" ''
+    export PATH="${config.systemd.services.redmine.path}"
+    export RAILS_ENV="production"
+
+    # move the schema from read-only db/ to writable cache/
+    export SCHEMA="${cfg.stateDir}/cache/schema.db"
+
+    cd ${cfg.stateDir}
+    #export HOME="${cfg.stateDir}"
+    #export REDMINE_LANG="en"
+    #export RAILS_CACHE="${cfg.stateDir}/cache"
+    #export RAILS_ETC="${cfg.stateDir}/config"
+    #export RAILS_LOG="${cfg.stateDir}/log"
+    #export RAILS_VAR="${cfg.stateDir}/var"
+    #export RAILS_PLUGINS="${cfg.stateDir}/plugins"
+    #export RAILS_PUBLIC="${cfg.stateDir}/public"
+    #export RAILS_TMP="${cfg.stateDir}/tmp"
+
+    # continue with wrapped bundle (setting the BUNDLE_* variables)
+    exec ${cfg.package}/share/redmine/bin/bundle "$@"
   '';
 
 in
@@ -40,6 +38,12 @@ in
         description = "Enable the Redmine service.";
       };
 
+      package = mkOption {
+        type = types.package;
+        default = pkgs.redmine;
+        description = "Redmine package to use.";
+      };
+
       user = mkOption {
         type = types.str;
         default = "redmine";
@@ -58,13 +62,12 @@ in
         description = "The state directory, logs and plugins are stored here.";
       };
 
-      extraConfig = mkOption {
-        type = types.lines;
-        default = "";
+      config = lib.mkOption {
+        type = types.attrsOf types.lines;
         description = ''
-          Extra configuration in configuration.yml.
-
-          See https://guides.rubyonrails.org/action_mailer_basics.html#action-mailer-configuration
+          This option defines the Redmine config/.
+          The attribute name defines the name of the file in config/,
+          and the attribute value defines the content of the file.
         '';
       };
 
@@ -131,16 +134,11 @@ in
       }
     ];
 
-    environment.systemPackages = [ pkgs.redmine ];
+    environment.systemPackages = [ cfg.package ];
 
     systemd.services.redmine = {
       after = [ "network.target" (if cfg.database.type == "mysql2" then "mysql.service" else "postgresql.service") ];
       wantedBy = [ "multi-user.target" ];
-      environment.HOME = "${pkgs.redmine}/share/redmine";
-      environment.RAILS_ENV = "production";
-      environment.RAILS_CACHE = "${cfg.stateDir}/cache";
-      environment.REDMINE_LANG = "en";
-      environment.SCHEMA = "${cfg.stateDir}/cache/schema.db";
       path = with pkgs; [
         imagemagickBig
         bazaar
@@ -149,45 +147,83 @@ in
         gitAndTools.git
         mercurial
         subversion
+        coreutils
+        findutils
+        gnused
       ];
       preStart = ''
-        # start with a fresh config directory every time
-        rm -rf ${cfg.stateDir}/config
-        cp -r ${pkgs.redmine}/share/redmine/config.dist ${cfg.stateDir}/config
-
-        # create the basic state directory layout pkgs.redmine expects
-        mkdir -p /run/redmine
-
-        for i in config files log plugins tmp; do
-          mkdir -p ${cfg.stateDir}/$i
-          ln -fs ${cfg.stateDir}/$i /run/redmine/$i
-        done
-
-        # ensure cache directory exists for db:migrate command
-        mkdir -p ${cfg.stateDir}/cache
-
-        # link in the application configuration
-        ln -fs ${configurationYml} ${cfg.stateDir}/config/configuration.yml
+        set -x
+        install -D -d -o ${cfg.user} -g ${cfg.group} -m 771 ${cfg.stateDir}
+
+        # preserve existing secret token
+        if test -e ${cfg.stateDir}/config/initializers/secret_token.rb; then
+          secret_token="$(cat ${cfg.stateDir}/config/initializers/secret_token.rb)"
+        else
+          secret_token=
+        fi
 
-        chmod -R ug+rwX,o-rwx+x ${cfg.stateDir}/
+        # clear everything which is not stateful, including config/
+        find ${cfg.stateDir} -mindepth 1 -maxdepth 1 \
+         -not '(' -name cache -or -name files -or -name log ')' \
+         -execdir rm -rf {} +
+
+        # link what's needed to run rake in ${cfg.stateDir},
+        # notably the plugins' tasks (see: bundle exec rake --tasks)
+        find ${cfg.package}/share/redmine -mindepth 1 -maxdepth 1 \
+         -not '(' -name cache -or -name files -or -name log \
+              -or -name config -or -name public -or -name tmp ')' \
+         -exec ln -fns -t ${cfg.stateDir} {} +
+
+        # create writable dirs
+        install -D -d -o ${cfg.user} -g ${cfg.group} -m 770 \
+         ${cfg.stateDir}/cache \
+         ${cfg.stateDir}/public \
+         ${cfg.stateDir}/public/plugin_assets \
+         ${cfg.stateDir}/tmp
+
+        # fills public/, keeping public/plugin_assets/ writable
+        find ${cfg.package}/share/redmine/public -mindepth 1 -maxdepth 1 \
+         -not '(' -name plugin_assets ')' \
+         -exec ln -fns -t ${cfg.stateDir}/public {} +
+
+        # expose wrapped bundle for manual maintenance
+        ln -fns ${bundle}/bin/bundle ${cfg.stateDir}/bundle
+
+        # fills config/
+        cp -r ${cfg.package}/share/redmine/config ${cfg.stateDir}/config
+        ${lib.concatStrings (lib.mapAttrsToList
+          (name: content: ''
+            mkdir -p "$(dirname "${cfg.stateDir}/config/${name}")"
+            ln -fns ${pkgs.writeText name content} ${cfg.stateDir}/config/${name}
+          '')
+          cfg.config)}
+
+        # restore or generate the secret token
+        if test -n "$secret_token"; then
+          cat >${cfg.stateDir}/config/initializers/secret_token.rb <<EOF
+          $secret_token
+        EOF
+        else
+          ${bundle}/bin/bundle exec rake generate_secret_token
+        fi
+        chmod 440 ${cfg.stateDir}/config/initializers/secret_token.rb
 
         # handle database.passwordFile
         DBPASS=$(head -n1 ${cfg.database.passwordFile})
-        cp -f ${databaseYml} ${cfg.stateDir}/config/database.yml
-        sed -e "s,#dbpass#,$DBPASS,g" -i ${cfg.stateDir}/config/database.yml
+        database_yml=$(sed -e "s,#dbpass#,$DBPASS,g" ${cfg.stateDir}/config/database.yml)
+        rm -f ${cfg.stateDir}/config/database.yml
+        cat >${cfg.stateDir}/config/database.yml <<EOF
+        $database_yml
+        EOF
         chmod 440 ${cfg.stateDir}/config/database.yml
 
-        # generate a secret token if required
-        if ! test -e "${cfg.stateDir}/config/initializers/secret_token.rb"; then
-          ${bundle} exec rake generate_secret_token
-          chmod 440 ${cfg.stateDir}/config/initializers/secret_token.rb
-        fi
-
         # ensure everything is owned by ${cfg.user}
         chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}
+        chmod -R ug+rwX,o-rwx ${cfg.stateDir}
 
-        ${bundle} exec rake db:migrate
-        ${bundle} exec rake redmine:load_default_data
+        ${bundle}/bin/bundle exec rake db:migrate
+        ${bundle}/bin/bundle exec rake redmine:load_default_data
+        ${bundle}/bin/bundle exec rake redmine:plugins:migrate
       '';
 
       serviceConfig = {
@@ -196,8 +232,8 @@ in
         User = cfg.user;
         Group = cfg.group;
         TimeoutSec = "300";
-        WorkingDirectory = "${pkgs.redmine}/share/redmine";
-        ExecStart="${bundle} exec rails server webrick -e production -P ${cfg.stateDir}/redmine.pid";
+        WorkingDirectory = "${cfg.package}/share/redmine";
+        ExecStart = "${bundle}/bin/bundle exec rails server webrick -e production -P ${cfg.stateDir}/redmine.pid";
       };
 
     };
@@ -208,6 +244,7 @@ in
         home = cfg.stateDir;
         createHome = true;
         uid = config.ids.uids.redmine;
+        useDefaultShell = true;
       });
 
     users.extraGroups = optionalAttrs (cfg.group == "redmine") (singleton
@@ -226,6 +263,30 @@ in
         text = cfg.database.password;
       })));
 
+    # Here and not in options' default= to be able to override
+    # individual attribute (eg. "configuration.yml") with lib.mkForce
+    # but keep the unchanged attributes (eg. "database.yml").
+    services.redmine.config = {
+      "database.yml" = ''
+        production:
+          adapter: ${cfg.database.type}
+          database: ${cfg.database.name}
+          host: ${cfg.database.host}
+          port: ${toString cfg.database.port}
+          username: ${cfg.database.user}
+          password: #dbpass#
+      '';
+      "configuration.yml" = ''
+        default:
+          scm_subversion_command: ${pkgs.subversion}/bin/svn
+          scm_mercurial_command: ${pkgs.mercurial}/bin/hg
+          scm_git_command: ${pkgs.gitAndTools.git}/bin/git
+          scm_cvs_command: ${pkgs.cvs}/bin/cvs
+          scm_bazaar_command: ${pkgs.bazaar}/bin/bzr
+          scm_darcs_command: ${pkgs.darcs}/bin/darcs
+      '';
+    };
+
   };
 
 }
diff --git a/pkgs/applications/version-management/redmine/Gemfile b/pkgs/applications/version-management/redmine/Gemfile
index 744d6bfdd74e..81827b399c60 100644
--- a/pkgs/applications/version-management/redmine/Gemfile
+++ b/pkgs/applications/version-management/redmine/Gemfile
@@ -58,61 +58,11 @@ end
 # configuration file
 require 'erb'
 require 'yaml'
-
 # NixOS - manually added to ensure mysql and postgres will always be include
 gem "mysql2", "~> 0.4.6", :platforms => [:mri, :mingw, :x64_mingw]
 gem "pg", "~> 0.18.1", :platforms => [:mri, :mingw, :x64_mingw]
-
-database_file = File.join(File.dirname(__FILE__), "config/database.yml")
-if File.exist?(database_file)
-  database_config = YAML::load(ERB.new(IO.read(database_file)).result)
-  adapters = database_config.values.map {|c| c['adapter']}.compact.uniq
-  if adapters.any?
-    adapters.each do |adapter|
-      case adapter
-      when 'mysql2'
-        gem "mysql2", "~> 0.4.6", :platforms => [:mri, :mingw, :x64_mingw]
-      when /postgresql/
-        gem "pg", "~> 0.18.1", :platforms => [:mri, :mingw, :x64_mingw]
-      when /sqlite3/
-        gem "sqlite3", (RUBY_VERSION < "2.0" && RUBY_PLATFORM =~ /mingw/ ? "1.3.12" : "~>1.3.12"),
-                       :platforms => [:mri, :mingw, :x64_mingw]
-      when /sqlserver/
-        gem "tiny_tds", (RUBY_VERSION >= "2.0" ? "~> 1.0.5" : "~> 0.7.0"), :platforms => [:mri, :mingw, :x64_mingw]
-        gem "activerecord-sqlserver-adapter", :platforms => [:mri, :mingw, :x64_mingw]
-      else
-        warn("Unknown database adapter `#{adapter}` found in config/database.yml, use Gemfile.local to load your own database gems")
-      end
-    end
-  else
-    warn("No adapter found in config/database.yml, please configure it first")
-  end
-else
-  warn("Please configure your config/database.yml first")
-end
-
-# NixOS - manually removed because I couldn't figure out how to get "bundle exec rails server webrick -e production" to ignore these groups
-#group :development do
-#  gem "rdoc", "~> 4.3"
-#  gem "yard"
-#end
-
-#group :test do
-#  gem "minitest"
-#  gem "rails-dom-testing"
-#  gem "mocha"
-#  gem "simplecov", "~> 0.9.1", :require => false
-#  # TODO: remove this after upgrading to Rails 5
-#  gem "test_after_commit", "~> 0.4.2"
-#  # For running UI tests
-#  gem "capybara"
-#  gem "selenium-webdriver", "~> 2.53.4"
-#end
-
-local_gemfile = File.join(File.dirname(__FILE__), "Gemfile.local")
-if File.exists?(local_gemfile)
-  eval_gemfile local_gemfile
-end
+gem "sqlite3", (RUBY_VERSION < "2.0" && RUBY_PLATFORM =~ /mingw/ ? "1.3.12" : "~>1.3.12"),
+  :platforms => [:mri, :mingw, :x64_mingw]
 
 # Load plugins' Gemfiles
 Dir.glob File.expand_path("../plugins/*/{Gemfile,PluginGemfile}", __FILE__) do |file|
diff --git a/pkgs/applications/version-management/redmine/Gemfile.lock b/pkgs/applications/version-management/redmine/Gemfile.lock
deleted file mode 100644
index 589537c2af75..000000000000
--- a/pkgs/applications/version-management/redmine/Gemfile.lock
+++ /dev/null
@@ -1,162 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    actionmailer (4.2.8)
-      actionpack (= 4.2.8)
-      actionview (= 4.2.8)
-      activejob (= 4.2.8)
-      mail (~> 2.5, >= 2.5.4)
-      rails-dom-testing (~> 1.0, >= 1.0.5)
-    actionpack (4.2.8)
-      actionview (= 4.2.8)
-      activesupport (= 4.2.8)
-      rack (~> 1.6)
-      rack-test (~> 0.6.2)
-      rails-dom-testing (~> 1.0, >= 1.0.5)
-      rails-html-sanitizer (~> 1.0, >= 1.0.2)
-    actionpack-xml_parser (1.0.2)
-      actionpack (>= 4.0.0, < 5)
-    actionview (4.2.8)
-      activesupport (= 4.2.8)
-      builder (~> 3.1)
-      erubis (~> 2.7.0)
-      rails-dom-testing (~> 1.0, >= 1.0.5)
-      rails-html-sanitizer (~> 1.0, >= 1.0.3)
-    activejob (4.2.8)
-      activesupport (= 4.2.8)
-      globalid (>= 0.3.0)
-    activemodel (4.2.8)
-      activesupport (= 4.2.8)
-      builder (~> 3.1)
-    activerecord (4.2.8)
-      activemodel (= 4.2.8)
-      activesupport (= 4.2.8)
-      arel (~> 6.0)
-    activesupport (4.2.8)
-      i18n (~> 0.7)
-      minitest (~> 5.1)
-      thread_safe (~> 0.3, >= 0.3.4)
-      tzinfo (~> 1.1)
-    addressable (2.5.2)
-      public_suffix (>= 2.0.2, < 4.0)
-    arel (6.0.4)
-    builder (3.2.3)
-    coderay (1.1.2)
-    concurrent-ruby (1.0.5)
-    crass (1.0.4)
-    css_parser (1.6.0)
-      addressable
-    erubis (2.7.0)
-    globalid (0.4.1)
-      activesupport (>= 4.2.0)
-    htmlentities (4.3.4)
-    i18n (0.7.0)
-    jquery-rails (3.1.5)
-      railties (>= 3.0, < 5.0)
-      thor (>= 0.14, < 2.0)
-    loofah (2.2.2)
-      crass (~> 1.0.2)
-      nokogiri (>= 1.5.9)
-    mail (2.6.6)
-      mime-types (>= 1.16, < 4)
-    mime-types (3.2.2)
-      mime-types-data (~> 3.2015)
-    mime-types-data (3.2018.0812)
-    mimemagic (0.3.2)
-    mini_portile2 (2.3.0)
-    minitest (5.11.3)
-    mysql2 (0.4.10)
-    net-ldap (0.12.1)
-    nokogiri (1.8.4)
-      mini_portile2 (~> 2.3.0)
-    pg (0.18.4)
-    protected_attributes (1.1.4)
-      activemodel (>= 4.0.1, < 5.0)
-    public_suffix (3.0.3)
-    rack (1.6.10)
-    rack-openid (1.4.2)
-      rack (>= 1.1.0)
-      ruby-openid (>= 2.1.8)
-    rack-test (0.6.3)
-      rack (>= 1.0)
-    rails (4.2.8)
-      actionmailer (= 4.2.8)
-      actionpack (= 4.2.8)
-      actionview (= 4.2.8)
-      activejob (= 4.2.8)
-      activemodel (= 4.2.8)
-      activerecord (= 4.2.8)
-      activesupport (= 4.2.8)
-      bundler (>= 1.3.0, < 2.0)
-      railties (= 4.2.8)
-      sprockets-rails
-    rails-deprecated_sanitizer (1.0.3)
-      activesupport (>= 4.2.0.alpha)
-    rails-dom-testing (1.0.9)
-      activesupport (>= 4.2.0, < 5.0)
-      nokogiri (~> 1.6)
-      rails-deprecated_sanitizer (>= 1.0.1)
-    rails-html-sanitizer (1.0.4)
-      loofah (~> 2.2, >= 2.2.2)
-    railties (4.2.8)
-      actionpack (= 4.2.8)
-      activesupport (= 4.2.8)
-      rake (>= 0.8.7)
-      thor (>= 0.18.1, < 2.0)
-    rake (12.3.1)
-    rbpdf (1.19.5)
-      htmlentities
-      rbpdf-font (~> 1.19.0)
-    rbpdf-font (1.19.1)
-    redcarpet (3.4.0)
-    request_store (1.0.5)
-    rmagick (2.16.0)
-    roadie (3.2.2)
-      css_parser (~> 1.4)
-      nokogiri (~> 1.5)
-    roadie-rails (1.1.1)
-      railties (>= 3.0, < 5.1)
-      roadie (~> 3.1)
-    ruby-openid (2.3.0)
-    sprockets (3.7.2)
-      concurrent-ruby (~> 1.0)
-      rack (> 1, < 3)
-    sprockets-rails (3.2.1)
-      actionpack (>= 4.0)
-      activesupport (>= 4.0)
-      sprockets (>= 3.0.0)
-    thor (0.20.0)
-    thread_safe (0.3.6)
-    tzinfo (1.2.5)
-      thread_safe (~> 0.1)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  actionpack-xml_parser
-  coderay (~> 1.1.1)
-  i18n (~> 0.7.0)
-  jquery-rails (~> 3.1.4)
-  mail (~> 2.6.4)
-  mime-types (~> 3.0)
-  mimemagic
-  mysql2 (~> 0.4.6)
-  net-ldap (~> 0.12.0)
-  nokogiri (~> 1.8.1)
-  pg (~> 0.18.1)
-  protected_attributes
-  rack-openid
-  rails (= 4.2.8)
-  rails-html-sanitizer (>= 1.0.3)
-  rbpdf (~> 1.19.3)
-  redcarpet (~> 3.4.0)
-  request_store (= 1.0.5)
-  rmagick (>= 2.14.0)
-  roadie (~> 3.2.1)
-  roadie-rails (~> 1.1.1)
-  ruby-openid (~> 2.3.0)
-  tzinfo-data
-
-BUNDLED WITH
-   1.16.1
diff --git a/pkgs/applications/version-management/redmine/default.nix b/pkgs/applications/version-management/redmine/default.nix
index 3c3fd4da33d4..c4dfebc20970 100644
--- a/pkgs/applications/version-management/redmine/default.nix
+++ b/pkgs/applications/version-management/redmine/default.nix
@@ -1,42 +1,96 @@
-{ stdenv, fetchurl, bundlerEnv, ruby }:
-
+{ stdenv, lib, fetchurl, bundlerEnv, ruby
+, callPackage, runCommand, buildEnv
+, git, openssl, glibc
+}:
 let
-  version = "3.4.6";
-  rubyEnv = bundlerEnv {
-    name = "redmine-env-${version}";
-
-    inherit ruby;
-    gemdir = ./.;
-  };
-in
-  stdenv.mkDerivation rec {
-    name = "redmine-${version}";
+  withPlugins = plugins:
+    let
+      version = "3.4.6";
+      propagatedPlugins =
+        with stdenv.lib;
+          filter (x: x ? isRedminePlugin)
+            (closePropagation plugins);
+      rubyEnv = bundlerEnv rec {
+        name  = "redmine-env-${version}";
+        pname = "redmine-env-${version}";
+        inherit ruby;
+        gemdir =
+          runCommand "gemfile-and-lockfile" {
+            buildInputs = [
+              ruby.devEnv
+              git
+              openssl
+              glibc # NOTE: for getent
+            ];
+          } (''
+              mkdir -p $out
+              cp ${./Gemfile} $out/Gemfile
+              mkdir $out/plugins
+            '' + lib.concatMapStringsSep "\n" (plugin: ''
+              mkdir $out/plugins/${plugin.pname}
+              for gemfile in Gemfile PluginGemFile; do
+                test ! -e ${plugin}/${plugin.pname}/$gemfile ||
+                cp ${plugin}/${plugin.pname}/$gemfile $out/plugins/${plugin.pname}
+              done
+            '') propagatedPlugins + ''
+              # NOTE: workaround from https://github.com/NixOS/nixpkgs/issues/8534
+              test ! -e /etc/ssl/certs/ca-certificates.crt ||
+              export SSL_CERT_FILE=/etc/ssl/certs/ca-certificates.crt
+              # NOTE: cache downloads in running user's home
+              export HOME="$(getent passwd "$(id -u)" | cut -f6 -d:)"
+              cd $out
+              bundle config without development test
+              bundle lock # NOTE: generate Gemfile.lock
+              bundix      # NOTE: generate gemset.nix
+            ''
+          );
+        gemset =
+          import "${gemdir}/gemset.nix" //
+          # NOTE: gemset entry using source.type="path"
+          #       to copy the above gemdir in rubyEnv.basicEnv.confFiles
+          { "redmine-env-${version}" = {
+              gemName = "redmine-env-${version}";
+              version = version;
+              source.type = "path";
+              path = ./.;
+              dependencies = [];
+            };
+          };
+      };
+      pluginEnv = buildEnv {
+        name = "redmine-plugins-${version}";
+        paths = propagatedPlugins;
+      };
+    in
+    stdenv.mkDerivation rec {
+      name = "redmine-${version}";
 
-    src = fetchurl {
-      url = "https://www.redmine.org/releases/${name}.tar.gz";
-      sha256 = "15akq6pn42w7cf7dg45xmvw06fixck1qznp7s8ix7nyxlmcyvcg3";
-    };
-
-    buildInputs = [ rubyEnv rubyEnv.wrappedRuby rubyEnv.bundler ];
+      src = fetchurl {
+        url = "https://www.redmine.org/releases/${name}.tar.gz";
+        sha256 = "15akq6pn42w7cf7dg45xmvw06fixck1qznp7s8ix7nyxlmcyvcg3";
+      };
 
-    buildPhase = ''
-      mv config config.dist
-    '';
+      buildInputs = [ rubyEnv rubyEnv.wrappedRuby rubyEnv.bundler ];
 
-    installPhase = ''
-      mkdir -p $out/share
-      cp -r . $out/share/redmine
+      passthru = {
+        plugins = callPackage ( import ./plugins.nix ) { };
+        inherit withPlugins;
+        inherit rubyEnv;
+      };
 
-      for i in config files log plugins tmp; do
-        rm -rf $out/share/redmine/$i
-        ln -fs /run/redmine/$i $out/share/redmine/
-      done
-    '';
+      installPhase = ''
+        mkdir -p $out/share
+        cp -r . $out/share/redmine
+      '' + lib.optionalString (propagatedPlugins != []) ''
+        cp -r ${pluginEnv}/* $out/share/redmine/plugins/
+      '';
 
-    meta = with stdenv.lib; {
-      homepage = http://www.redmine.org/;
-      platforms = platforms.linux;
-      maintainers = [ maintainers.garbas ];
-      license = licenses.gpl2;
+      meta = with stdenv.lib; {
+        homepage = http://www.redmine.org/;
+        platforms = platforms.linux;
+        maintainers = [ ];
+        license = licenses.gpl2;
+      };
     };
-  }
+in
+withPlugins []
diff --git a/pkgs/applications/version-management/redmine/gemset.nix b/pkgs/applications/version-management/redmine/gemset.nix
deleted file mode 100644
index 7423fcdb9fb9..000000000000
--- a/pkgs/applications/version-management/redmine/gemset.nix
+++ /dev/null
@@ -1,472 +0,0 @@
-{
-  actionmailer = {
-    dependencies = ["actionpack" "actionview" "activejob" "mail" "rails-dom-testing"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0pr3cmr0bpgg5d0f6wy1z6r45n14r9yin8jnr4hi3ssf402xpc0q";
-      type = "gem";
-    };
-    version = "4.2.8";
-  };
-  actionpack = {
-    dependencies = ["actionview" "activesupport" "rack" "rack-test" "rails-dom-testing" "rails-html-sanitizer"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "09fbazl0ja80na2wadfp3fzmdmdy1lsb4wd2yg7anbj0zk0ap7a9";
-      type = "gem";
-    };
-    version = "4.2.8";
-  };
-  actionpack-xml_parser = {
-    dependencies = ["actionpack"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "17am4nd7x6g8x7f8i35rzzv2qrxlkc230rbgzg98af0yf50j8gka";
-      type = "gem";
-    };
-    version = "1.0.2";
-  };
-  actionview = {
-    dependencies = ["activesupport" "builder" "erubis" "rails-dom-testing" "rails-html-sanitizer"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1mg4a8143q2wjhjq4mngl69jkv249z5jvg0jkdribdv4zkg586rp";
-      type = "gem";
-    };
-    version = "4.2.8";
-  };
-  activejob = {
-    dependencies = ["activesupport" "globalid"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0kazbpfgzz6cdmwjnlb9m671ps4qgggwv2hy8y9xi4h96djyyfqz";
-      type = "gem";
-    };
-    version = "4.2.8";
-  };
-  activemodel = {
-    dependencies = ["activesupport" "builder"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "11vhh7zmp92880s5sx8r32v2p0b7xg039mfr92pjynpkz4q901ld";
-      type = "gem";
-    };
-    version = "4.2.8";
-  };
-  activerecord = {
-    dependencies = ["activemodel" "activesupport" "arel"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1kk4dhn8jfhqfsf1dmb3a183gix6k46xr6cjkxj0rp51w2za1ns0";
-      type = "gem";
-    };
-    version = "4.2.8";
-  };
-  activesupport = {
-    dependencies = ["i18n" "minitest" "thread_safe" "tzinfo"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0wibdzd2f5l5rlsw1a1y3j3fhw2imrrbkxggdraa6q9qbdnc66hi";
-      type = "gem";
-    };
-    version = "4.2.8";
-  };
-  addressable = {
-    dependencies = ["public_suffix"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0viqszpkggqi8hq87pqp0xykhvz60g99nwmkwsb0v45kc2liwxvk";
-      type = "gem";
-    };
-    version = "2.5.2";
-  };
-  arel = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0nfcrdiys6q6ylxiblky9jyssrw2xj96fmxmal7f4f0jj3417vj4";
-      type = "gem";
-    };
-    version = "6.0.4";
-  };
-  builder = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0qibi5s67lpdv1wgcj66wcymcr04q6j4mzws6a479n0mlrmh5wr1";
-      type = "gem";
-    };
-    version = "3.2.3";
-  };
-  coderay = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "15vav4bhcc2x3jmi3izb11l4d9f3xv8hp2fszb7iqmpsccv1pz4y";
-      type = "gem";
-    };
-    version = "1.1.2";
-  };
-  concurrent-ruby = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "183lszf5gx84kcpb779v6a2y0mx9sssy8dgppng1z9a505nj1qcf";
-      type = "gem";
-    };
-    version = "1.0.5";
-  };
-  crass = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0bpxzy6gjw9ggjynlxschbfsgmx8lv3zw1azkjvnb8b9i895dqfi";
-      type = "gem";
-    };
-    version = "1.0.4";
-  };
-  css_parser = {
-    dependencies = ["addressable"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0gwvf8mc8gnz4aizfijplv3594998h2j44ydakpzsdmkivs07v61";
-      type = "gem";
-    };
-    version = "1.6.0";
-  };
-  erubis = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1fj827xqjs91yqsydf0zmfyw9p4l2jz5yikg3mppz6d7fi8kyrb3";
-      type = "gem";
-    };
-    version = "2.7.0";
-  };
-  globalid = {
-    dependencies = ["activesupport"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "02smrgdi11kziqi9zhnsy9i6yr2fnxrqlv3lllsvdjki3cd4is38";
-      type = "gem";
-    };
-    version = "0.4.1";
-  };
-  htmlentities = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1nkklqsn8ir8wizzlakncfv42i32wc0w9hxp00hvdlgjr7376nhj";
-      type = "gem";
-    };
-    version = "4.3.4";
-  };
-  i18n = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1i5z1ykl8zhszsxcs8mzl8d0dxgs3ylz8qlzrw74jb0gplkx6758";
-      type = "gem";
-    };
-    version = "0.7.0";
-  };
-  jquery-rails = {
-    dependencies = ["railties" "thor"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1lk7xqmms45czylxs22kv5khlbm7a0yqcchqijxb9m10zsqc6lp5";
-      type = "gem";
-    };
-    version = "3.1.5";
-  };
-  loofah = {
-    dependencies = ["crass" "nokogiri"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0yjs6wbcj3n06d3xjqpy3qbpx0bfa12h3x2rbpc2k33ldjlkx6zy";
-      type = "gem";
-    };
-    version = "2.2.2";
-  };
-  mail = {
-    dependencies = ["mime-types"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0d7lhj2dw52ycls6xigkfz6zvfhc6qggply9iycjmcyj9760yvz9";
-      type = "gem";
-    };
-    version = "2.6.6";
-  };
-  mime-types = {
-    dependencies = ["mime-types-data"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0fjxy1jm52ixpnv3vg9ld9pr9f35gy0jp66i1njhqjvmnvq0iwwk";
-      type = "gem";
-    };
-    version = "3.2.2";
-  };
-  mime-types-data = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "07wvp0aw2gjm4njibb70as6rh5hi1zzri5vky1q6jx95h8l56idc";
-      type = "gem";
-    };
-    version = "3.2018.0812";
-  };
-  mimemagic = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "00ibc1mhvdfyfyl103xwb45621nwyqxf124cni5hyfhag0fn1c3q";
-      type = "gem";
-    };
-    version = "0.3.2";
-  };
-  mini_portile2 = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "13d32jjadpjj6d2wdhkfpsmy68zjx90p49bgf8f7nkpz86r1fr11";
-      type = "gem";
-    };
-    version = "2.3.0";
-  };
-  minitest = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0icglrhghgwdlnzzp4jf76b0mbc71s80njn5afyfjn4wqji8mqbq";
-      type = "gem";
-    };
-    version = "5.11.3";
-  };
-  mysql2 = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0qjd97w6a0w9aldsrhb2y6jrc4wnnlbj5j8kcl7pp7vviwa0r5iq";
-      type = "gem";
-    };
-    version = "0.4.10";
-  };
-  net-ldap = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0z1j0zklbbx3vi91zcd2v0fnkfgkvq3plisa6hxaid8sqndyak46";
-      type = "gem";
-    };
-    version = "0.12.1";
-  };
-  nokogiri = {
-    dependencies = ["mini_portile2"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1h9nml9h3m0mpvmh8jfnqvblnz5n5y3mmhgfc38avfmfzdrq9bgc";
-      type = "gem";
-    };
-    version = "1.8.4";
-  };
-  pg = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "07dv4ma9xd75xpsnnwwg1yrpwpji7ydy0q1d9dl0yfqbzpidrw32";
-      type = "gem";
-    };
-    version = "0.18.4";
-  };
-  protected_attributes = {
-    dependencies = ["activemodel"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "18lvrvmcwjvjr2mrn20vaf68a0q6mg4cy9f0m1i7x83p0ljhhyar";
-      type = "gem";
-    };
-    version = "1.1.4";
-  };
-  public_suffix = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "08q64b5br692dd3v0a9wq9q5dvycc6kmiqmjbdxkxbfizggsvx6l";
-      type = "gem";
-    };
-    version = "3.0.3";
-  };
-  rack = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0in0amn0kwvzmi8h5zg6ijrx5wpsf8h96zrfmnk1kwh2ql4sxs2q";
-      type = "gem";
-    };
-    version = "1.6.10";
-  };
-  rack-openid = {
-    dependencies = ["rack" "ruby-openid"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0sg85yn981j3a0iri3ch4znzdwscvz29l7vrk3dafqw4fdg31llc";
-      type = "gem";
-    };
-    version = "1.4.2";
-  };
-  rack-test = {
-    dependencies = ["rack"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0h6x5jq24makgv2fq5qqgjlrk74dxfy62jif9blk43llw8ib2q7z";
-      type = "gem";
-    };
-    version = "0.6.3";
-  };
-  rails = {
-    dependencies = ["actionmailer" "actionpack" "actionview" "activejob" "activemodel" "activerecord" "activesupport" "railties" "sprockets-rails"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0dpbf3ybzbhqqkwg5vi60121860cr8fybvchrxk5wy3f2jcj0mch";
-      type = "gem";
-    };
-    version = "4.2.8";
-  };
-  rails-deprecated_sanitizer = {
-    dependencies = ["activesupport"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0qxymchzdxww8bjsxj05kbf86hsmrjx40r41ksj0xsixr2gmhbbj";
-      type = "gem";
-    };
-    version = "1.0.3";
-  };
-  rails-dom-testing = {
-    dependencies = ["activesupport" "nokogiri" "rails-deprecated_sanitizer"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0wssfqpn00byhvp2372p99mphkcj8qx6pf6646avwr9ifvq0q1x6";
-      type = "gem";
-    };
-    version = "1.0.9";
-  };
-  rails-html-sanitizer = {
-    dependencies = ["loofah"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1gv7vr5d9g2xmgpjfq4nxsqr70r9pr042r9ycqqnfvw5cz9c7jwr";
-      type = "gem";
-    };
-    version = "1.0.4";
-  };
-  railties = {
-    dependencies = ["actionpack" "activesupport" "rake" "thor"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0bavl4hj7bnl3ryqi9rvykm410kflplgingkcxasfv1gdilddh4g";
-      type = "gem";
-    };
-    version = "4.2.8";
-  };
-  rake = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1idi53jay34ba9j68c3mfr9wwkg3cd9qh0fn9cg42hv72c6q8dyg";
-      type = "gem";
-    };
-    version = "12.3.1";
-  };
-  rbpdf = {
-    dependencies = ["htmlentities" "rbpdf-font"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "021fda3gcz9pyydxnn40vs1nrkycwslb9ip4q0yg3hlip41k1b49";
-      type = "gem";
-    };
-    version = "1.19.5";
-  };
-  rbpdf-font = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0pxlr0l4vf785qpy55m439dyii63a26l0sd0yyhbwwcy9zm9hd1v";
-      type = "gem";
-    };
-    version = "1.19.1";
-  };
-  redcarpet = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0h9qz2hik4s9knpmbwrzb3jcp3vc5vygp9ya8lcpl7f1l9khmcd7";
-      type = "gem";
-    };
-    version = "3.4.0";
-  };
-  request_store = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1ky19wb6mpq6dxb81a0h4hnzx7a4ka99n9ay2syi68djbr4bkbbh";
-      type = "gem";
-    };
-    version = "1.0.5";
-  };
-  rmagick = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0m9x15cdlkcb9826s3s2jd97hxf50hln22p94x8hcccxi1lwklq6";
-      type = "gem";
-    };
-    version = "2.16.0";
-  };
-  roadie = {
-    dependencies = ["css_parser" "nokogiri"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0frp5yb07ib9y1k43shd4xjkb9a6wavhqq892l8yi9y73qi2cqbc";
-      type = "gem";
-    };
-    version = "3.2.2";
-  };
-  roadie-rails = {
-    dependencies = ["railties" "roadie"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1hxgl5marq2hi6lcc73f7g6afd7dz4w893rrgrbh7m3k8zrwjyk1";
-      type = "gem";
-    };
-    version = "1.1.1";
-  };
-  ruby-openid = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0yzaf2c1i88757554wk38rxqmj0xzgmwk2zx7gi98w2zx42d17pn";
-      type = "gem";
-    };
-    version = "2.3.0";
-  };
-  sprockets = {
-    dependencies = ["concurrent-ruby" "rack"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "182jw5a0fbqah5w9jancvfmjbk88h8bxdbwnl4d3q809rpxdg8ay";
-      type = "gem";
-    };
-    version = "3.7.2";
-  };
-  sprockets-rails = {
-    dependencies = ["actionpack" "activesupport" "sprockets"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0ab42pm8p5zxpv3sfraq45b9lj39cz9mrpdirm30vywzrwwkm5p1";
-      type = "gem";
-    };
-    version = "3.2.1";
-  };
-  thor = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0nmqpyj642sk4g16nkbq6pj856adpv91lp4krwhqkh2iw63aszdl";
-      type = "gem";
-    };
-    version = "0.20.0";
-  };
-  thread_safe = {
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0nmhcgq6cgz44srylra07bmaw99f5271l0dpsvl5f75m44l0gmwy";
-      type = "gem";
-    };
-    version = "0.3.6";
-  };
-  tzinfo = {
-    dependencies = ["thread_safe"];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1fjx9j327xpkkdlxwmkl3a8wqj7i4l4jwlrv3z13mg95z9wl253z";
-      type = "gem";
-    };
-    version = "1.2.5";
-  };
-}
\ No newline at end of file
diff --git a/pkgs/applications/version-management/redmine/plugins.nix b/pkgs/applications/version-management/redmine/plugins.nix
new file mode 100644
index 000000000000..e86469fab719
--- /dev/null
+++ b/pkgs/applications/version-management/redmine/plugins.nix
@@ -0,0 +1,124 @@
+{ stdenv, fetchgit, fetchFromGitHub }:
+let
+  mkPlugin =
+   { pname
+   , version
+   , passthru ? {}
+   , installPhase ? ""
+   , ... } @ attrs:
+    stdenv.mkDerivation (attrs // {
+      name = "redmine-plugin-${pname}-${version}";
+      inherit pname;
+      installPhase = ''
+        mkdir $out
+        cp -r $src $out/${pname}
+        ${installPhase}
+      '';
+      passthru = passthru // {
+        # NOTE: used as a filter when collecting propagatedPlugins.
+        isRedminePlugin = true;
+      };
+    });
+in rec {
+  redmine_git_hosting = mkPlugin rec {
+    pname = "redmine_git_hosting";
+    version = "5d695c798c113e4de54b354632712b6876e4f362";
+
+    src = fetchgit {
+      # NOTE: fetchFromGitHub not working, zip/tar files are missing
+      #owner  = "jbox-web";
+      #repo   = "redmine_git_hosting";
+      url    = "https://github.com/jbox-web/${pname}";
+      rev    = version;
+      sha256 = "1vps0rcig99m7r93bsvx5g89hrc4l39ymhm23g94j4kff91id7x0";
+    };
+
+    propagatedBuildInputs = [
+      redmine_bootstrap_kit
+    ];
+
+    # NOTE: to configure this plugin you can install
+    # a ${redmine.stateDir}/redmine_git_hosting_settings.yml
+    # then run ${redmine.stateDir}/bundle exec rake redmine_git_hosting:update_settings
+    installPhase = ''
+      # Remove development code to avoid installing its dependencies.
+      chmod -R +w $out/${pname}
+      rm -rf $out/${pname}/spec
+      rm -f  $out/${pname}/lib/tasks/ci_tools.rake
+    '';
+
+    meta = with stdenv.lib; {
+      homepage = http://redmine-git-hosting.io/;
+      description = "A Redmine plugin which makes configuring your own Git hosting easy ;)";
+      license = licenses.mit;
+      platforms = platforms.all;
+      maintainers = [ ];
+    };
+  };
+
+  redmine_bootstrap_kit = mkPlugin rec {
+    pname = "redmine_bootstrap_kit";
+    version = "c992de1a47df5be86377c49e069e7230652bd1e7";
+
+    src = fetchgit {
+      # NOTE: fetchFromGitHub not working, zip/tar files are missing
+      #owner  = "jbox-web";
+      #repo   = "redmine_bootstrap_kit";
+      url    = "https://github.com/jbox-web/${pname}";
+      rev    = version;
+      sha256 = "04zvb1z53dv191g5yhlhflckyialgvwmsj95zix0j221yljbjvmr";
+    };
+
+    meta = with stdenv.lib; {
+      homepage = https://jbox-web.github.io/redmine_bootstrap_kit/;
+      description = "A Redmine plugin which makes developing your own Redmine plugin easy ;)";
+      license = licenses.mit;
+      platforms = platforms.all;
+      maintainers = [ ];
+    };
+  };
+
+  clipboard_image_paste = mkPlugin rec {
+    pname = "clipboard_image_paste";
+    version = "bcf0c2c8420cb6236a7a14e93fd21904abe49fa5";
+
+    src = fetchgit {
+      # NOTE: fetchFromGitHub not working, zip/tar files are missing
+      #owner  = "peclik";
+      #repo   = pname;
+      url    = "https://github.com/peclik/${pname}";
+      rev    = version;
+      sha256 = "0zj2qj9zpd2w2mhbcifsqlldjfvbapp7kms3plfyg69h8rj0bb80";
+    };
+
+    meta = with stdenv.lib; {
+      homepage = https://www.redmine.org/plugins/clipboard_image_paste;
+      description = "Paste image from clipboard as an attachment.";
+      license = licenses.gpl2;
+      platforms = platforms.all;
+      maintainers = [ ];
+    };
+  };
+
+  redmine_revision_branches = mkPlugin rec {
+    pname = "redmine_revision_branches";
+    version = "2424a61b8ad5d3cd0b08a42f0bc08023ef525e98";
+
+    src = fetchgit {
+      # NOTE: fetchFromGitHub not working, zip/tar files are missing
+      #owner  = "tleish";
+      #repo   = pname;
+      url    = "https://github.com/tleish/${pname}";
+      rev    = version;
+      sha256 = "0xr8hh97parzja3xvdvia4wr5ah0r4yiq3ryxip3pvmvg39mh1j2";
+    };
+
+    meta = with stdenv.lib; {
+      homepage = https://www.redmine.org/plugins/clipboard_image_paste;
+      description = "Add branch information to the revision detail screen for a specific checkin";
+      license = licenses.mit;
+      platforms = platforms.all;
+      maintainers = [ ];
+    };
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 26409db6d01d..4f2fce544091 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4900,6 +4900,12 @@ with pkgs;
   redir = callPackage ../tools/networking/redir { };
 
   redmine = callPackage ../applications/version-management/redmine { };
+  redmineWithPlugins = redmine.withPlugins;
+  redmine-full = redmineWithPlugins (with redmine.plugins; [
+    redmine_git_hosting
+    clipboard_image_paste
+    redmine_revision_branches
+  ]);
 
   redsocks = callPackage ../tools/networking/redsocks { };
 
