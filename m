From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/froide: init module
Date: Wed, 23 Dec 2026 14:35:43 +0000
Message-ID: <606442.patch.3bfe27d39363@nixpkgs.nixlore.dev>
In-Reply-To: <606442@nixpkgs.nixlore.dev>
References: <606442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606442/commits/3bfe27d393630669b92f4847fa1f41df14b9bd39
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223143543.xefdzoGQc-BxrI5s4AXIZK5nJhhYZTlT898EL1uWrsA@z>

Assisted-by: OpenCode (DeepSeek V4.1 Flash 1214)
---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/froide.nix    | 329 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/froide.nix               |  40 +++
 5 files changed, 373 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/froide.nix
 create mode 100644 nixos/tests/web-apps/froide.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d4db3c192897..d2803bd484fe 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -32,6 +32,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [Froide](https://github.com/okfde/froide), a Freedom of Information portal, with support for extra Django apps. Available as [services.froide](#opt-services.froide.enable).
+
 - [Brave](https://brave.com), a Chromium-based web browser. Available as [programs.brave](#opt-programs.brave.enable). Note that if you were previously configuring Brave via [programs.chromium](#opt-programs.chromium.enable), you can only use one of the two modules; using `programs.brave` is recommended.
 
 - Management of `$XDG_*_HOME` environment variables from [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/). Available as [xdg.directories](#opt-xdg.directories.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9aa75d68218f..1ff753068847 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1754,6 +1754,7 @@
   ./services/web-apps/freescout.nix
   ./services/web-apps/freshrss.nix
   ./services/web-apps/froide-govplan.nix
+  ./services/web-apps/froide.nix
   ./services/web-apps/galene-stt.nix
   ./services/web-apps/galene.nix
   ./services/web-apps/gancio.nix
diff --git a/nixos/modules/services/web-apps/froide.nix b/nixos/modules/services/web-apps/froide.nix
new file mode 100644
index 000000000000..8949efddad41
--- /dev/null
+++ b/nixos/modules/services/web-apps/froide.nix
@@ -0,0 +1,329 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.froide;
+  python = cfg.package.python;
+  pythonFmt = pkgs.formats.pythonVars { };
+
+  extraApps = map (
+    app:
+    let
+      name = app.pname or (lib.getName app);
+      module = app.passthru.froideApp or (lib.replaceStrings [ "-" ] [ "_" ] name);
+    in
+    {
+      inherit app module;
+      urls = app.passthru.froideUrls or null;
+      installedApps = app.passthru.froideInstalledApps or [ ];
+      settingsModule = app.passthru.froideSettings or null;
+    }
+  ) cfg.extraApps;
+
+  settings = lib.recursiveUpdate {
+    DEBUG = false;
+    ALLOWED_HOSTS = [
+      cfg.hostName
+      "localhost"
+      "127.0.0.1"
+    ];
+    SITE_URL = "https://${cfg.hostName}";
+    SITE_NAME = "Froide";
+    SITE_EMAIL = "info@${cfg.hostName}";
+    SECRET_URLS = {
+      admin = "admin";
+    };
+    DATABASES.default = {
+      ENGINE = "django.contrib.gis.db.backends.postgis";
+      NAME = cfg.databaseName;
+      USER = cfg.databaseUser;
+      HOST = "/run/postgresql";
+    };
+    STATIC_ROOT = "${cfg.dataDir}/static";
+    MEDIA_ROOT = "${cfg.dataDir}/media";
+    FRONTEND_BUILD_DIR = "${cfg.package}/${python.sitePackages}/froide/build";
+    EXTRA_APPS = lib.unique (lib.concatMap (app: app.installedApps ++ [ app.module ]) extraApps);
+    EXTRA_SETTINGS_MODULES = lib.filter (m: m != null) (map (app: app.settingsModule) extraApps);
+    CELERY_TASK_ALWAYS_EAGER = true;
+    ELASTICSEARCH_DSL_SIGNAL_PROCESSOR = "django_elasticsearch_dsl.signals.BaseSignalProcessor";
+  } cfg.settings;
+
+  settingsValues = pythonFmt.generate "froide_settings_values.py" settings;
+
+  settingsModule = pkgs.writeText "froide_settings.py" ''
+    import importlib
+    import os
+
+    from froide.settings import Base, German, SSLSite
+    import froide_settings_values as _values
+
+
+    class Production(Base, German, SSLSite):
+        pass
+
+
+    for _name in dir(_values):
+        if _name.isupper():
+            setattr(Production, _name, getattr(_values, _name))
+
+    Production.INSTALLED_APPS = list(Base.INSTALLED_APPS.default) + [
+        _app
+        for _app in getattr(_values, "EXTRA_APPS", [])
+        if _app not in Base.INSTALLED_APPS.default
+    ]
+    Production.ROOT_URLCONF = "froide_generated_urls"
+
+    _froide_config = dict(Base.FROIDE_CONFIG)
+    _froide_config.update(getattr(_values, "FROIDE_CONFIG", {}))
+    Production.FROIDE_CONFIG = _froide_config
+
+    for _module_name in getattr(_values, "EXTRA_SETTINGS_MODULES", []):
+        _settings_module = importlib.import_module(_module_name)
+        _configure = getattr(_settings_module, "configure", None)
+        if _configure is not None:
+            _configure(Production)
+
+    _secret_file = os.path.join(
+        os.environ.get("CREDENTIALS_DIRECTORY", ""), "secret_key"
+    )
+    if os.path.exists(_secret_file):
+        with open(_secret_file) as _f:
+            Production.SECRET_KEY = _f.read().strip()
+  '';
+
+  extraAppUrls = lib.filter (url: url != null) (map (app: app.urls) extraApps);
+
+  urlsModule = pkgs.writeText "froide_generated_urls.py" ''
+    from django.urls import include, path
+    from froide.urls import urlpatterns as froide_urlpatterns
+
+    urlpatterns = []
+    ${lib.concatStringsSep "\n" (
+      map (url: ''urlpatterns += [path("", include("${url}"))]'') extraAppUrls
+    )}
+    urlpatterns += froide_urlpatterns
+  '';
+
+  manageModule = pkgs.writeText "froide_manage.py" ''
+    import sys
+
+    from configurations.management import execute_from_command_line
+
+    if __name__ == "__main__":
+        execute_from_command_line(["froide"] + sys.argv[1:])
+  '';
+
+  settingsDir = pkgs.runCommand "froide-settings-python" { } ''
+    mkdir -p $out
+    cp ${settingsModule} $out/froide_settings.py
+    cp ${settingsValues} $out/froide_settings_values.py
+    cp ${urlsModule} $out/froide_generated_urls.py
+    cp ${manageModule} $out/froide_manage.py
+  '';
+
+  froideManage = pkgs.writeShellScriptBin "froide-manage" ''
+    export DJANGO_SETTINGS_MODULE=froide_settings
+    export DJANGO_CONFIGURATION=Production
+    export PYTHONPATH=${pythonPath}
+    export GDAL_LIBRARY_PATH=${pkgs.gdal}/lib/libgdal.so
+    export GEOS_LIBRARY_PATH=${pkgs.geos}/lib/libgeos_c.so
+    exec ${python.interpreter} ${settingsDir}/froide_manage.py "$@"
+  '';
+
+  appPythonPath = lib.concatMap (app: [
+    "${app.app}/${python.sitePackages}"
+    (app.app.passthru.pythonPath or (python.pkgs.makePythonPath (app.app.dependencies or [ ])))
+  ]) extraApps;
+
+  pythonPath = lib.concatStringsSep ":" (
+    [
+      "${settingsDir}"
+      "${cfg.package}/${python.sitePackages}"
+      (cfg.package.passthru.pythonPath or (python.pkgs.makePythonPath (cfg.package.dependencies or [ ])))
+    ]
+    ++ appPythonPath
+  );
+
+  postgresSetup = pkgs.writeText "froide-postgis-setup.sql" ''
+    CREATE EXTENSION IF NOT EXISTS postgis;
+  '';
+in
+{
+  options.services.froide = {
+    enable = lib.mkEnableOption "Froide Freedom of Information portal";
+
+    package = lib.mkPackageOption pkgs "froide" { };
+
+    hostName = lib.mkOption {
+      type = lib.types.str;
+      default = "localhost";
+      description = "FQDN for the Froide instance.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8000;
+      description = "Local TCP port for the Froide web server.";
+    };
+
+    workers = lib.mkOption {
+      type = lib.types.ints.positive;
+      default = 2;
+      description = "Number of Gunicorn worker processes.";
+    };
+
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/froide";
+      description = "Directory to store Froide media, static files and state.";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "froide";
+      description = "User account for the Froide service.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "froide";
+      description = "Group for the Froide service.";
+    };
+
+    databaseName = lib.mkOption {
+      type = lib.types.str;
+      default = "froide";
+      description = "PostgreSQL database name for Froide.";
+    };
+
+    databaseUser = lib.mkOption {
+      type = lib.types.str;
+      default = "froide";
+      description = "PostgreSQL user for Froide.";
+    };
+
+    secretKeyFile = lib.mkOption {
+      type = lib.types.path;
+      description = "Path to a file containing the Django secret key.";
+    };
+
+    extraApps = lib.mkOption {
+      type = lib.types.listOf lib.types.package;
+      default = [ ];
+      description = "Additional Python packages providing Froide Django apps.";
+      example = lib.literalExpression "[ pkgs.froide-animal ]";
+    };
+
+    settings = lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = pythonFmt.type;
+      };
+      default = { };
+      description = "Django settings overrides for Froide.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open the local web port in the firewall.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.package ? python;
+        message = "services.froide: package must be a Froide Python application with `passthru.python`.";
+      }
+    ];
+
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+
+    environment.systemPackages = [ froideManage ];
+
+    services.postgresql = {
+      enable = true;
+      ensureDatabases = [ cfg.databaseName ];
+      ensureUsers = [
+        {
+          name = cfg.databaseUser;
+          ensureDBOwnership = true;
+        }
+      ];
+      extensions = ps: with ps; [ postgis ];
+    };
+
+    services.nginx = {
+      enable = lib.mkDefault true;
+      virtualHosts.${cfg.hostName}.locations = {
+        "/".proxyPass = "http://127.0.0.1:${toString cfg.port}";
+        "/static/".alias = "${cfg.dataDir}/static/";
+        "/media/".alias = "${cfg.dataDir}/media/";
+      };
+    };
+
+    systemd.services.postgresql-setup.serviceConfig.ExecStartPost = [
+      "${lib.getExe' config.services.postgresql.package "psql"} -d ${cfg.databaseName} -f ${postgresSetup}"
+    ];
+
+    systemd.services.froide = {
+      description = "Froide Freedom of Information portal";
+      wantedBy = [ "multi-user.target" ];
+      after = [
+        "postgresql.target"
+        "network.target"
+        "systemd-tmpfiles-setup.service"
+      ];
+
+      path = [ pkgs.coreutils ];
+
+      environment = {
+        DJANGO_SETTINGS_MODULE = "froide_settings";
+        DJANGO_CONFIGURATION = "Production";
+        PYTHONPATH = pythonPath;
+        GDAL_LIBRARY_PATH = "${pkgs.gdal}/lib/libgdal.so";
+        GEOS_LIBRARY_PATH = "${pkgs.geos}/lib/libgeos_c.so";
+      };
+
+      preStart = ''
+        mkdir -p "${cfg.dataDir}/media" "${cfg.dataDir}/static"
+        versionFile="${cfg.dataDir}/src-version"
+        version=$(cat "$versionFile" 2>/dev/null || echo 0)
+        if [ "$version" != "${cfg.package.version}" ]; then
+          ${lib.getExe froideManage} migrate --noinput
+          ${lib.getExe froideManage} collectstatic --noinput --clear
+          echo "${cfg.package.version}" > "$versionFile"
+        fi
+      '';
+
+      script = ''
+        exec ${python.pkgs.gunicorn}/bin/gunicorn froide.wsgi:application \
+          --bind 127.0.0.1:${toString cfg.port} \
+          --workers ${toString cfg.workers}
+      '';
+
+      serviceConfig = {
+        Restart = "always";
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = cfg.dataDir;
+        StateDirectory = lib.mkIf (cfg.dataDir == "/var/lib/froide") "froide";
+        ReadWritePaths = [ cfg.dataDir ];
+        LoadCredential = [ "secret_key:${cfg.secretKeyFile}" ];
+        TimeoutStartSec = "5m";
+      };
+    };
+
+    users.users.${cfg.user} = lib.mkIf (cfg.user == "froide") {
+      isSystemUser = true;
+      group = cfg.group;
+      home = cfg.dataDir;
+    };
+    users.groups.${cfg.group} = lib.mkIf (cfg.group == "froide") { };
+  };
+
+  meta.maintainers = with lib.maintainers; [ onny ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d428fc904590..9101ef3f4d9a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -729,6 +729,7 @@ in
   freetube = discoverTests (import ./freetube.nix);
   freshrss = import ./freshrss { inherit runTest; };
   frigate = runTest ./frigate.nix;
+  froide = runTest ./web-apps/froide.nix;
   froide-govplan = runTest ./web-apps/froide-govplan.nix;
   frp = runTest ./frp.nix;
   frr = runTest ./frr.nix;
diff --git a/nixos/tests/web-apps/froide.nix b/nixos/tests/web-apps/froide.nix
new file mode 100644
index 000000000000..6cde269f5f65
--- /dev/null
+++ b/nixos/tests/web-apps/froide.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+{
+  name = "froide";
+
+  meta.maintainers = with lib.maintainers; [ onny ];
+
+  nodes.machine = {
+    virtualisation.memorySize = 4096;
+
+    environment.etc."froide-secret".text = "froide-test-secret-key";
+
+    services.froide = {
+      enable = true;
+      hostName = "localhost";
+      secretKeyFile = "/etc/froide-secret";
+      extraApps = [ pkgs.froide-animal ];
+      settings.SITE_NAME = "Froide Animal";
+    };
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("froide.service", timeout=300)
+    machine.wait_for_open_port(8000)
+
+    with subtest("Homepage loads"):
+        machine.succeed("curl -fsS http://127.0.0.1:8000/ | grep -q 'animal.js'")
+
+    with subtest("Demo data can be seeded and served by the API"):
+        machine.succeed("runuser -u froide -- froide-manage seed_demo")
+        machine.succeed(
+            "curl -fsS 'http://127.0.0.1:8000/api/v1/venue/?lat=48.714&lng=8.74&radius=5000' | grep -q 'Hof Dicke'"
+        )
+  '';
+}
