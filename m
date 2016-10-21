From: "Fernando J Pando" <fernando.pando@stelligent.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildbot: 0.9.0rc4 -> 0.9.0.post1
Date: Fri, 21 Oct 2016 21:12:43 +0000
Message-ID: <19759.patch.a4de1df6e01d@nixpkgs.nixlore.dev>
In-Reply-To: <19759@nixpkgs.nixlore.dev>
References: <19759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19759/commits/a4de1df6e01db8f896ceba2d0871312ba1786d02
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- updates buildbot to version 9 release
- adds nixos configuration module
- fixes buildbot-www package deps
- re-hardcode path to tail
- builbot configuration via module vars
---
 nixos/modules/module-list.nix                 |   1 +
 .../buildbot/master.nix                       | 255 ++++++++++++++++++
 .../tools/build-managers/buildbot/default.nix |   8 +-
 .../tools/build-managers/buildbot/plugins.nix |  21 +-
 .../tools/build-managers/buildbot/worker.nix  |   4 +-
 5 files changed, 272 insertions(+), 17 deletions(-)
 create mode 100644 nixos/modules/services/continuous-integration/buildbot/master.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 63c8155c08a1..4de107f0178a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -134,6 +134,7 @@
   ./services/computing/torque/server.nix
   ./services/computing/torque/mom.nix
   ./services/computing/slurm/slurm.nix
+  ./services/continuous-integration/buildbot/master.nix
   ./services/continuous-integration/buildkite-agent.nix
   ./services/continuous-integration/hydra/default.nix
   ./services/continuous-integration/gitlab-runner.nix
diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
new file mode 100644
index 000000000000..39decea19ed5
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/buildbot/master.nix
@@ -0,0 +1,255 @@
+# NixOS module for Buildbot continous integration server.
+
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.buildbot-master;
+  configFile = if cfg.masterCfg != "" then
+    pkgs.writeText "master.cfg" ''
+      ${cfg.masterCfg}
+    ''
+    else
+    pkgs.writeText "master.cfg" ''
+      from buildbot.plugins import *
+      c = BuildmasterConfig = {}
+      c['workers'] = [ worker.Worker('${cfg.workerUser}', '${cfg.workerPass}') ]
+      c['protocols'] = {'pb': {'port': ${cfg.workerPort}}}
+      c['title'] = "${cfg.title}"
+      c['titleURL'] = "${cfg.titleUrl}"
+      c['buildbotURL'] = "${cfg.buildbotUrl}"
+      c['db'] = { 'db_url' : "${cfg.dbUrl}" }
+      c['www'] = dict(port=${cfg.port})
+
+      factory = util.BuildFactory()
+      for step in [ ${cfg.factorySteps} ]:
+        factory.addStep(step)
+
+      c['change_source'] = []
+      for source in [ ${cfg.changeSource} ]:
+        c['change_source'].append(source)
+
+      c['schedulers'] = []
+      for sched in [ ${cfg.schedulers} ]:
+        c['schedulers'].append(sched)
+
+      c['builders'] = []
+      for build in [ ${cfg.builders} ]:
+        c['builders'].append(build)
+
+      c['status'] = []
+      for stat in [ ${cfg.status} ]:
+        c['status'].append(stat)
+    '';
+
+in {
+  options = {
+    services.buildbot-master = {
+
+      ###  REQUIRED OPTIONS  ###
+
+      factorySteps = mkOption {
+        type = types.str;
+        description = "Factory Steps";
+        default = "";
+
+        #example = "\\
+        #  \"steps.Git(repourl='git://github.com/buildbot/pyflakes.git', mode='incremental')\", \\
+        #  \"steps.ShellCommand(command=['trial', 'pyflakes'])\" \\
+        #";
+      };
+
+      changeSource = mkOption {
+        type = types.str;
+        description = "List of Change Sources.";
+        default = "";
+
+        #example = " \\
+        #  \"changes.GitPoller('git://github.com/buildbot/pyflakes.git', workdir='gitpoller-workdir', branch='master', pollinterval=300)\" \\
+        #";
+      };
+
+
+      ###  DEFAULTED OPTIONS  ###
+
+      enable = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Whether to enable the Buildbot continuous integration server.";
+      };
+
+      masterCfg = mkOption {
+        type = types.str;
+        description = "Optionally pass entire raw master.cfg file.";
+        default = "";
+      };
+
+      schedulers = mkOption {
+        type = types.str;
+        description = "List of Schedulers.";
+        default = " \\
+          \"schedulers.SingleBranchScheduler(name='all', change_filter=util.ChangeFilter(branch='master'), treeStableTimer=None, builderNames=['runtests'])\", \\
+          \"schedulers.ForceScheduler(name='force',builderNames=['runtests'])\" \\
+        ";
+      };
+
+      builders = mkOption {
+        type = types.str;
+        description = "List of Builders.";
+        default = " \\
+          \"util.BuilderConfig(name='runtests',workernames=['default-worker'],factory=factory)\" \\
+        ";
+      };
+
+      status = mkOption {
+        default = "";
+        type = types.str;
+        description = "List of status notification endpoints.";
+      };
+
+      user = mkOption {
+        default = "buildbot";
+        type = types.str;
+        description = "User the buildbot server should execute under.";
+      };
+
+      group = mkOption {
+        default = "buildbot";
+        type = types.str;
+        description = "Primary group of buildbot user.";
+      };
+
+      extraGroups = mkOption {
+        type = types.listOf types.str;
+        default = [ "nixbld" ];
+        description = "List of extra groups that the buildbot user should be a part of.";
+      };
+
+      home = mkOption {
+        default = "/home/buildbot";
+        type = types.path;
+        description = "Buildbot home directory.";
+      };
+
+      buildbotDir = mkOption {
+        default = "${cfg.home}/master";
+        type = types.path;
+        description = "Specifies the Buildbot directory.";
+      };
+
+      workerUser = mkOption {
+        default = "default-worker";
+        type = types.str;
+        description = "Buildbot Worker User.";
+      };
+
+      workerPass = mkOption {
+        default = "pass";
+        type = types.str;
+        description = "Buildbot Worker Password.";
+      };
+
+      workerPort = mkOption {
+        default = "9989";
+        type = types.str;
+        description = "Buildbot Worker Port.";
+      };
+
+      listenAddress = mkOption {
+        default = "0.0.0.0";
+        type = types.str;
+        description = "Specifies the bind address on which the buildbot HTTP interface listens.";
+      };
+
+      buildbotUrl = mkOption {
+        default = "http://localhost:8010/";
+        type = types.str;
+        description = "Specifies the Buildbot URL.";
+      };
+
+      title = mkOption {
+        default = "Buildbot";
+        type = types.str;
+        description = "Specifies the Buildbot Title.";
+      };
+
+      titleUrl = mkOption {
+        default = "Buildbot";
+        type = types.str;
+        description = "Specifies the Buildbot TitleURL.";
+      };
+
+      dbUrl = mkOption {
+        default = "sqlite:///state.sqlite";
+        type = types.str;
+        description = "Specifies the database connection string.";
+      };
+
+      port = mkOption {
+        default = "8010";
+        type = types.str;
+        description = "Specifies port number on which the buildbot HTTP interface listens.";
+      };
+
+      packages = mkOption {
+        default = [ pkgs.buildbot-ui ];
+        type = types.listOf types.package;
+        description = "Packages to add to PATH for the buildbot process.";
+      };
+
+      environment = mkOption {
+        default = {};
+        type = with types; attrsOf str;
+        description = "Additional environment variables to be passed.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.extraGroups = optional (cfg.group == "buildbot") {
+      name = "buildbot";
+    };
+
+    users.extraUsers = optional (cfg.user == "buildbot") {
+      name = "buildbot";
+      description = "buildbot user";
+      isNormalUser = true;
+      createHome = true;
+      home = cfg.home;
+      group = cfg.group;
+      extraGroups = cfg.extraGroups;
+      useDefaultShell = true;
+    };
+
+    systemd.services.buildbot-master = {
+      description = "Buildbot Continuous Integration Server";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      path = cfg.packages;
+
+      serviceConfig = {
+        Type = "forking";
+        User = cfg.user;
+        Group = cfg.group;
+        WorkingDirectory = cfg.home;
+      };
+
+      preStart = ''
+        mkdir -vp ${cfg.buildbotDir}
+        chown -c ${cfg.user}:${cfg.group} ${cfg.buildbotDir}
+        cat ${configFile} | tee ${cfg.buildbotDir}/master.cfg
+        ${pkgs.buildbot-ui}/bin/buildbot create-master ${cfg.buildbotDir}
+      '';
+
+      script = "${pkgs.buildbot-ui}/bin/buildbot start ${cfg.buildbotDir}";
+
+      postStart = ''
+        until [[ $(${pkgs.curl}/bin/curl -s --head -w '\n%{http_code}' http://localhost:${cfg.port} | tail -n1) =~ ^(200|403)$ ]]; do
+          sleep 1
+        done
+      '';
+    };
+  };
+
+}
diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
index d16b83a2831c..4d080f7a9cd9 100644
--- a/pkgs/development/tools/build-managers/buildbot/default.nix
+++ b/pkgs/development/tools/build-managers/buildbot/default.nix
@@ -3,10 +3,10 @@
 pythonPackages.buildPythonApplication (rec {
   name = "${pname}-${version}";
   pname = "buildbot";
-  version = "0.9.0rc4";
+  version = "0.9.0.post1";
   src = fetchurl {
     url = "mirror://pypi/b/${pname}/${name}.tar.gz";
-    sha256 = "16bnrr5qkfpnby9sw9azcagnw0ybi7d8bpdlga2a4c61jg2d5dnc";
+    sha256 = "18rnsp691cnmbymlch6czx3mrcmifmf6dk97h9nslgfkkyf25n5g";
   };
 
   buildInputs = with pythonPackages; [
@@ -57,9 +57,11 @@ pythonPackages.buildPythonApplication (rec {
   preInstall = ''
     # writes out a file that can't be read properly
     sed -i.bak -e '69,84d' buildbot/test/unit/test_www_config.py
+  '';
 
+  postPatch = ''
     # re-hardcode path to tail
-    sed -i.bak 's|/usr/bin/tail|${coreutils}/bin/tail|' buildbot/scripts/logwatcher.py
+    sed -i 's|/usr/bin/tail|${coreutils}/bin/tail|' buildbot/scripts/logwatcher.py
   '';
 
   postFixup = ''
diff --git a/pkgs/development/tools/build-managers/buildbot/plugins.nix b/pkgs/development/tools/build-managers/buildbot/plugins.nix
index 09f8b1e750a5..2875f6942a9e 100644
--- a/pkgs/development/tools/build-managers/buildbot/plugins.nix
+++ b/pkgs/development/tools/build-managers/buildbot/plugins.nix
@@ -4,11 +4,11 @@ let
   buildbot-pkg = pythonPackages.buildPythonPackage rec {
     name = "${pname}-${version}";
     pname = "buildbot-pkg";
-    version = "0.9.0rc4";
+    version = "0.9.0.post1";
 
     src = fetchurl {
       url = "mirror://pypi/b/${pname}/${name}.tar.gz";
-      sha256 = "0dfdyc3x0926dynzdl9w7z0p84w287l362mxdl3r6wl87gkisr10";
+      sha256 = "0frmnc73dsyc9mjnrnpm4vdrwb7c63gc6maq6xvlp486v7sdhjbi";
     };
 
     propagatedBuildInputs = with pythonPackages; [ setuptools ];
@@ -23,22 +23,19 @@ let
   };
 
 in {
-
   www = pythonPackages.buildPythonPackage rec {
     name = "${pname}-${version}";
     pname = "buildbot_www";
-    version = "0.9.0rc4";
+    version = "0.9.0.post1";
 
     # NOTE: wheel is used due to buildbot circular dependency
     format = "wheel";
 
     src = fetchurl {
-      url = "https://pypi.python.org/packages/78/45/b43bd85695cd0178f8bac9c3b394062e9eb46f489b655c11e950e54278a2/${name}-py2-none-any.whl";
-      sha256 = "0ixi0y0jhbql55swsvy0jin1v6xf4q4mw9p5n9sll2h10lyp9h0p";
+      url = "https://pypi.python.org/packages/02/d0/fc56ee27a09498638a47dcc5637ee5412ab7a67bfb4b3ff47e041f3d7b66/${name}-py2-none-any.whl";
+      sha256 = "14ghch67k6090736n89l401swz7r9hnk2zlmdb59niq8lg7dyg9q";
     };
 
-    propagatedBuildInputs = [ buildbot-pkg ];
-
     meta = with stdenv.lib; {
       homepage = http://buildbot.net/;
       description = "Buildbot UI";
@@ -51,11 +48,11 @@ in {
   console-view = pythonPackages.buildPythonPackage rec {
     name = "${pname}-${version}";
     pname = "buildbot-console-view";
-    version = "0.9.0rc4";
+    version = "0.9.0.post1";
 
     src = fetchurl {
       url = "mirror://pypi/b/${pname}/${name}.tar.gz";
-      sha256 = "1fig635yg5dgn239g9wzfpw9wc3p91lcl9nnig9k7fijz85pwrva";
+      sha256 = "0dc7rb7mrpva5gj7l57i96a78d6yj28pkkj9hfim1955z9dgn58l";
     };
 
     propagatedBuildInputs = [ buildbot-pkg ];
@@ -72,11 +69,11 @@ in {
   waterfall-view = pythonPackages.buildPythonPackage rec {
     name = "${pname}-${version}";
     pname = "buildbot-waterfall-view";
-    version = "0.9.0rc4";
+    version = "0.9.0.post1";
 
     src = fetchurl {
       url = "mirror://pypi/b/${pname}/${name}.tar.gz";
-      sha256 = "08kh966grj9b4mif337vv7bqy5ixz8xz31ml63wysjb65djnjbk8";
+      sha256 = "0x9vvw15zzgj4w3qcxh8r10rb36ni0qh1215y7wbawh5lggnjm0g";
     };
 
     propagatedBuildInputs = [ buildbot-pkg ];
diff --git a/pkgs/development/tools/build-managers/buildbot/worker.nix b/pkgs/development/tools/build-managers/buildbot/worker.nix
index 01b2051aaa6d..7d7ecc1c52d3 100644
--- a/pkgs/development/tools/build-managers/buildbot/worker.nix
+++ b/pkgs/development/tools/build-managers/buildbot/worker.nix
@@ -3,11 +3,11 @@
 pythonPackages.buildPythonApplication (rec {
   name = "${pname}-${version}";
   pname = "buildbot-worker";
-  version = "0.9.0rc4";
+  version = "0.9.0.post1";
 
   src = fetchurl {
     url = "mirror://pypi/b/${pname}/${name}.tar.gz";
-    sha256 = "1fv40pki1awv5f2z9vd7phjk7dlsy1cp4blsy2vdhqwbc7112a8c";
+    sha256 = "1f8ij3y62r9z7qv92x21rg9h9whhakkwv59rgniq09j64ggjz8lx";
   };
 
   buildInputs = with pythonPackages; [ setuptoolsTrial mock ];
