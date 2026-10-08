From: "Hritwik" <git@thorin.theoakenshield.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tlog: init module
Date: Thu, 08 Oct 2026 15:59:50 +0000
Message-ID: <571777.patch.ec4abe7cc4b9@nixpkgs.nixlore.dev>
In-Reply-To: <571777@nixpkgs.nixlore.dev>
References: <571777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571777/commits/ec4abe7cc4b9ee6f22d720e4f377473bd8b6e6a0
X-GitHub-Login: HritwikSinghal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

programs.tlog installs tlog-rec-session as a setuid wrapper, so it can
be used as the login shell of users whose terminal sessions should be
recorded to the journal for auditing. programs.tlog.users sets it as
the login shell of the listed users. Settings for tlog-rec,
tlog-rec-session and tlog-play are validated with the real binaries at
build time. Adds a VM test and links it from the package.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/redirects.json               |  15 ++
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/tlog.md                |  84 ++++++
 nixos/modules/programs/tlog.nix               | 255 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/tlog.nix                          | 125 +++++++++
 pkgs/by-name/tl/tlog/package.nix              |   9 +-
 8 files changed, 490 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/programs/tlog.md
 create mode 100644 nixos/modules/programs/tlog.nix
 create mode 100644 nixos/tests/tlog.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 0d3767a0d5c3..d6c7bed5c4bf 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1,4 +1,7 @@
 {
+  "module-programs-tlog-configuration": [
+    "index.html#module-programs-tlog-configuration"
+  ],
   "module-services-jellystat": [
     "index.html#module-services-jellystat"
   ],
@@ -38,6 +41,18 @@
   "module-services-mesh-llm-plugins": [
     "index.html#module-services-mesh-llm-plugins"
   ],
+  "module-programs-tlog": [
+    "index.html#module-programs-tlog"
+  ],
+  "module-programs-tlog-limitations": [
+    "index.html#module-programs-tlog-limitations"
+  ],
+  "module-programs-tlog-replay": [
+    "index.html#module-programs-tlog-replay"
+  ],
+  "module-programs-tlog-usage": [
+    "index.html#module-programs-tlog-usage"
+  ],
   "module-services-netbird-relay": [
     "index.html#module-services-netbird-relay"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..2ff119ad3dab 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -12,6 +12,8 @@
 
 - [Cloud Foundry CLI](https://github.com/cloudfoundry/cli), the command line client for Cloud Foundry, with declarative plugin management. Available as [programs.cloudfoundry-cli](#opt-programs.cloudfoundry-cli.enable).
 
+- [tlog](https://github.com/Scribery/tlog), a terminal I/O recorder that logs user sessions to the systemd journal for auditing and replays them with `tlog-play`. Available as [programs.tlog](#opt-programs.tlog.enable).
+
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f94da27e010a..8ddd57ff1fef 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -355,6 +355,7 @@
   ./programs/throne.nix
   ./programs/thunar.nix
   ./programs/thunderbird.nix
+  ./programs/tlog.nix
   ./programs/tmux.nix
   ./programs/traceroute.nix
   ./programs/trippy.nix
diff --git a/nixos/modules/programs/tlog.md b/nixos/modules/programs/tlog.md
new file mode 100644
index 000000000000..a2f8423a3603
--- /dev/null
+++ b/nixos/modules/programs/tlog.md
@@ -0,0 +1,84 @@
+# tlog {#module-programs-tlog}
+
+[tlog](https://github.com/Scribery/tlog) records terminal I/O of user sessions, by default to the systemd journal, and replays it with {command}`tlog-play`.
+
+## Recording a user's sessions {#module-programs-tlog-usage}
+
+```nix
+{
+  programs.tlog.enable = true;
+  programs.tlog.users = [ "alice" ];
+}
+```
+
+Console and SSH logins of `alice` are now recorded.
+The login shell of each user in [](#opt-programs.tlog.users) becomes the setuid {command}`tlog-rec-session` wrapper, which runs [](#opt-programs.tlog.settings.rec-session.shell), the same shell for all of them.
+Only terminal output is logged by default; [](#module-programs-tlog-configuration) shows how to also log input.
+
+Users not declared in [](#opt-users.users), such as LDAP or SSSD users, cannot be listed.
+Set their login shell to {file}`/run/wrappers/bin/tlog-rec-session` in the directory instead.
+
+tlog records each audit session once: the first {command}`tlog-rec-session` in a session takes a lock in {file}`/run/tlog`, and nested ones (for example `su - alice` from an already recorded session) run unrecorded, since their output is already captured by the outer one.
+
+## Configuration {#module-programs-tlog-configuration}
+
+[](#opt-programs.tlog.settings.rec-session) configures recorded logins:
+
+```nix
+{
+  programs.tlog.settings.rec-session = {
+    log.input = true;
+    notice = "\nThis session is recorded for audit.\n\n";
+    latency = 2;
+    limit = {
+      rate = 8192;
+      burst = 16384;
+      action = "delay";
+    };
+  };
+}
+```
+
+Recorded sessions now also log typed input, including passwords, and show a custom banner instead of the default notice.
+tlog writes buffered output to the journal after at most 2 seconds instead of 10, and throttles logging to 8192 bytes per second after a burst of 16384 bytes.
+With `limit.action = "delay"`, throttled output is logged late; `"drop"` discards it, and `"pass"`, the default, applies no limit.
+
+To send recordings to syslog instead of the journal:
+
+```nix
+{
+  programs.tlog.settings.rec-session = {
+    writer = "syslog";
+    syslog.priority = "notice";
+  };
+}
+```
+
+Syslog entries carry no `TLOG_REC` journal field, so [](#module-programs-tlog-replay) does not apply to them.
+
+Unknown keys and wrong types in `settings` fail the system build rather than locking recorded users out at login.
+This check runs the tlog binaries, so it is skipped when cross-compiling.
+
+## Limitations {#module-programs-tlog-limitations}
+
+- Processes without an audit session ID all share one lock, so while one of them is recorded, every other one runs unrecorded.
+  Console and SSH logins get an audit session ID; {command}`su` and {command}`runuser` started from a system service do not, unless [](#opt-security.pam.services._name_.setLoginUid) is enabled for them.
+- The wrapper is not listed in {file}`/etc/shells`, so recorded users cannot {command}`chsh` away from it.
+  Services that check that file with `pam_shells`, such as GDM, refuse recorded users unless you add it to [](#opt-environment.shells).
+- The recorded shell is not a login shell: the setuid wrapper replaces `argv[0]`, so tlog never sees the leading `-` that {command}`login` and {command}`sshd` pass.
+  Interactive bash still loads {file}`/etc/profile`, through {file}`/etc/bashrc`; non-interactive commands such as `su - alice -c ...` do not.
+- {command}`tlog-rec-session` applies the `TLOG_REC_SESSION_CONF_FILE`, `TLOG_REC_SESSION_CONF_TEXT` and `TLOG_REC_SESSION_SHELL` environment variables on top of {file}`/etc/tlog/tlog-rec-session.conf`.
+  Do not let recorded users set environment variables at login, for example with `PermitUserEnvironment` or `AcceptEnv` in [](#opt-services.openssh.settings).
+- If `root` is listed in [](#opt-programs.tlog.users), {command}`sulogin` runs the rescue and emergency shells through tlog too, so a tlog failure there leaves no recovery shell.
+- With [](#opt-systemd.sysusers.enable), an account that already exists, such as `root`, keeps its old login shell when it is added to [](#opt-programs.tlog.users) later, because {command}`systemd-sysusers` does not change existing accounts.
+
+## Replaying a session {#module-programs-tlog-replay}
+
+Each recording carries a `TLOG_REC` journal field:
+
+```ShellSession
+$ journalctl TLOG_USER=alice -o verbose | grep TLOG_REC
+$ tlog-play -r journal -M TLOG_REC=$RECORDING_ID
+```
+
+With `reader = "journal"` in [](#opt-programs.tlog.settings.play), omit `-r journal`.
diff --git a/nixos/modules/programs/tlog.nix b/nixos/modules/programs/tlog.nix
new file mode 100644
index 000000000000..146d0b68aa14
--- /dev/null
+++ b/nixos/modules/programs/tlog.nix
@@ -0,0 +1,255 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.tlog;
+  settingsFormat = pkgs.formats.json { };
+  wrapper = "${config.security.wrapperDir}/tlog-rec-session";
+
+  # tlog rejects unknown keys and wrong types at startup, which for
+  # tlog-rec-session means every recorded user is locked out. Catch that at
+  # build time by loading the generated file with the real binary: a binary
+  # run from a `.libs` directory reads its config from the parent directory.
+  validatedConf =
+    prog:
+    let
+      conf = settingsFormat.generate "tlog-${prog}.conf" cfg.settings.${prog};
+    in
+    if pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform then
+      pkgs.runCommand "tlog-${prog}.conf" { } ''
+        mkdir -p check/.libs
+        cp ${cfg.package}/bin/tlog-${prog} check/.libs/
+        cp ${cfg.package}/share/tlog/tlog-${prog}.default.conf check/
+        cp ${conf} check/tlog-${prog}.conf
+        check/.libs/tlog-${prog} --version > /dev/null
+        cp ${conf} $out
+      ''
+    # Cross: the binary cannot run on the build platform, so skip the check.
+    else
+      conf;
+
+  settingsOption =
+    {
+      example,
+      description,
+      options ? { },
+    }:
+    lib.mkOption {
+      type = lib.types.submodule {
+        freeformType = settingsFormat.type;
+        inherit options;
+      };
+      default = { };
+      inherit example description;
+    };
+in
+{
+  options.programs.tlog = {
+    enable = lib.mkEnableOption "tlog terminal I/O session recording";
+
+    package = lib.mkPackageOption pkgs "tlog" { };
+
+    users = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [ "alice" ];
+      description = ''
+        Users whose sessions are recorded, by their attribute name in
+        {option}`users.users` (not their login name). Their login shell is set
+        to the {command}`tlog-rec-session` wrapper, which runs
+        {option}`programs.tlog.settings.rec-session.shell` for all of them.
+
+        Each user must be declared and enabled in {option}`users.users`; for
+        users from a directory such as LDAP or SSSD, set the login shell in the
+        directory instead. Setting a listed user's
+        {option}`users.users.<name>.shell` elsewhere is an error unless that
+        definition has default priority, as {option}`users.defaultUserShell`
+        does. Listing `root` makes root's console and SSH
+        logins, including the rescue and emergency shells, depend on tlog
+        working.
+      '';
+    };
+
+    settings = {
+      "rec" = settingsOption {
+        example = {
+          writer = "journal";
+        };
+        description = ''
+          Configuration for {command}`tlog-rec`, written to
+          {file}`/etc/tlog/tlog-rec.conf`; values here override the package
+          defaults. {command}`tlog-rec` records a command or shell started by
+          hand; recorded logins use
+          {option}`programs.tlog.settings.rec-session` instead.
+
+          `writer` selects where recordings go: `"file"` (the default; set
+          `file.path` or pass `--file-path`), `"journal"` or `"syslog"`.
+          Other keys set what is logged (`log.input`, `log.output`,
+          `log.window`) and rate limits (`limit.rate`, `limit.burst`,
+          `limit.action`). See {manpage}`tlog-rec.conf(5)`, installed with
+          the package, for all keys and their values.
+        '';
+      };
+      rec-session = settingsOption {
+        example = {
+          log.input = true;
+        };
+        description = ''
+          Configuration for {command}`tlog-rec-session`, written to
+          {file}`/etc/tlog/tlog-rec-session.conf`; values here override the
+          package defaults. {command}`tlog-rec-session` records the logins of
+          the users in {option}`programs.tlog.users`.
+
+          `writer` selects where recordings go: `"journal"` (the default),
+          `"syslog"` or `"file"` (set `file.path`). Other keys set the banner
+          shown at login (`notice`), what is logged (`log.input`,
+          `log.output`, `log.window`) and rate limits (`limit.rate`,
+          `limit.burst`, `limit.action`). See
+          {manpage}`tlog-rec-session.conf(5)`, installed with the package,
+          for all keys and their values.
+        '';
+        options.shell = lib.mkOption {
+          type = lib.types.either lib.types.shellPackage lib.types.path;
+          # Upstream defaults to /bin/bash, which does not exist on NixOS.
+          default = "/run/current-system/sw/bin/bash";
+          example = lib.literalExpression "pkgs.zsh";
+          # A package would otherwise serialize to its store directory. Use
+          # shellPath, not lib.getExe: for busybox the shell is ash, not the
+          # main program.
+          apply = shell: if lib.isDerivation shell then "${shell}${shell.shellPath}" else shell;
+          description = "Shell that {command}`tlog-rec-session` spawns and records.";
+        };
+      };
+      play = settingsOption {
+        example = {
+          reader = "journal";
+        };
+        description = ''
+          Configuration for {command}`tlog-play`, written to
+          {file}`/etc/tlog/tlog-play.conf`; values here override the package
+          defaults. {command}`tlog-play` replays recordings.
+
+          `reader` selects where recordings are read from: `"file"` (the
+          default; set `file.path`), `"journal"` (pick a recording with
+          `tlog-play -M TLOG_REC=<id>`) or `"es"` for Elasticsearch (set
+          `es.baseurl` and `es.query`). See {manpage}`tlog-play.conf(5)`,
+          installed with the package, for all keys and their values.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkMerge [
+    {
+      # Outside mkIf: otherwise listed users would silently go unrecorded
+      # whenever tlog is disabled, for example by a profile's mkForce.
+      warnings =
+        lib.optional (!cfg.enable && cfg.users != [ ])
+          "programs.tlog.users is set but programs.tlog.enable is false, so ${lib.concatStringsSep ", " cfg.users} will not be recorded.";
+    }
+    (lib.mkIf cfg.enable {
+      # Not caught by the --version check above: tlog only notices a missing
+      # path when it opens the log sink, so every recorded login would fail.
+      # tlog-rec is exempt: its default writer is "file", with the path passed
+      # on the command line.
+      assertions = [
+        {
+          assertion =
+            (cfg.settings.rec-session.writer or null) == "file"
+            -> (cfg.settings.rec-session.file.path or "") != "";
+          message = ''programs.tlog.settings.rec-session.writer = "file" requires file.path.'';
+        }
+        {
+          # Without wrappers the shell of every recorded user points at a file
+          # that is never created, locking them out.
+          assertion = config.security.enableWrappers;
+          message = "programs.tlog requires security.enableWrappers: tlog-rec-session runs as a setuid wrapper.";
+        }
+        {
+          assertion = !lib.elem "tlog" cfg.users;
+          message = "programs.tlog.users must not contain tlog, the account tlog-rec-session runs as.";
+        }
+      ]
+      ++ lib.concatMap (
+        name:
+        let
+          user = config.users.users.${name};
+        in
+        [
+          {
+            # uid alone counts as declared: that is how NixOS declares root.
+            # A disabled account is never created, so its shell is never set.
+            assertion = user.enable && (user.isNormalUser || user.isSystemUser || user.uid != null);
+            message = "programs.tlog.users contains ${name}, but users.users.${name} is not a declared, enabled account. Entries are users.users attribute names, not login names; set the login shell of directory (LDAP/SSSD) users in the directory instead.";
+          }
+          {
+            # A higher-priority definition (mkForce) would otherwise win silently
+            # and leave the user unrecorded.
+            assertion = user.shell == wrapper;
+            message = "users.users.${name}.shell is overridden elsewhere, so ${name}, listed in programs.tlog.users, would not be recorded.";
+          }
+        ]
+      ) cfg.users;
+
+      # tlog-rec and tlog-play are the admin-facing tools (ad-hoc recording,
+      # replaying sessions from the journal).
+      environment.systemPackages = [ cfg.package ];
+      # The wrapper is deliberately not added to environment.shells: chsh only
+      # lets a user change a shell that is listed there, so listing it would let
+      # recorded users switch themselves to an unrecorded shell. Upstream dropped
+      # it from its RPM for the same reason.
+
+      # The binaries refuse to start without these files, so always create them.
+      environment.etc = lib.genAttrs' [ "rec" "rec-session" "play" ] (
+        prog:
+        lib.nameValuePair "tlog/tlog-${prog}.conf" {
+          source = validatedConf prog;
+        }
+      );
+
+      # tlog-rec-session runs setuid/setgid tlog so that it can create the
+      # session locks in /run/tlog, which users cannot write to directly (a
+      # pre-created lock would skip recording). It drops back to the user
+      # before spawning the shell. This does not fully protect the locks:
+      # upstream applies TLOG_REC_SESSION_* environment variables even when
+      # setuid, including the file writer's path, which it opens as tlog.
+      security.wrappers.tlog-rec-session = {
+        source = "${cfg.package}/bin/tlog-rec-session";
+        owner = "tlog";
+        group = "tlog";
+        setuid = true;
+        setgid = true;
+      };
+
+      # The lock dir compiled into the binaries is /var/run/tlog.
+      systemd.tmpfiles.settings.tlog."/run/tlog".d = {
+        user = "tlog";
+        group = "tlog";
+        mode = "0755";
+      };
+
+      users.users = lib.mkMerge [
+        {
+          tlog = {
+            isSystemUser = true;
+            group = "tlog";
+            description = "tlog session recording";
+          };
+        }
+        (lib.genAttrs cfg.users (_: {
+          shell = wrapper;
+        }))
+      ];
+      users.groups.tlog = { };
+    })
+  ];
+
+  meta = {
+    doc = ./tlog.md;
+    maintainers = with lib.maintainers; [ oakenshield ];
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index af6ef0de25b8..9268d183a433 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1926,6 +1926,7 @@ in
   tinydns = runTest ./tinydns.nix;
   tinyproxy = runTest ./tinyproxy.nix;
   tinywl = runTest ./tinywl.nix;
+  tlog = runTest ./tlog.nix;
   tlshd = runTest ./tlshd.nix;
   tlsrouter = runTest ./tlsrouter.nix;
   tlsrpt = runTest ./tlsrpt.nix;
diff --git a/nixos/tests/tlog.nix b/nixos/tests/tlog.nix
new file mode 100644
index 000000000000..fb671ef82bd8
--- /dev/null
+++ b/nixos/tests/tlog.nix
@@ -0,0 +1,125 @@
+{ pkgs, lib, ... }:
+
+let
+  inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
+in
+{
+  name = "tlog";
+  meta.maintainers = with lib.maintainers; [ oakenshield ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      programs.tlog = {
+        enable = true;
+        users = [ "alice" ];
+        # Flush quickly so the test does not wait out the default 10s latency.
+        settings.rec-session.latency = 1;
+        # A package rather than a path, to cover its conversion to the binary.
+        settings.rec-session.shell = pkgs.dash;
+        # Set here rather than with -r below, so the replay proves the
+        # generated tlog-play.conf is read.
+        settings.play.reader = "journal";
+      };
+
+      services.openssh.enable = true;
+
+      users.users.alice = {
+        isNormalUser = true;
+        password = "foobar";
+        openssh.authorizedKeys.keys = [ snakeOilPublicKey ];
+      };
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      wrapper = "${nodes.machine.security.wrapperDir}/tlog-rec-session";
+      shell = nodes.machine.programs.tlog.settings.rec-session.shell;
+    in
+    ''
+      import json
+
+      def recorded(marker):
+          machine.wait_until_succeeds(
+              f"journalctl TLOG_USER=alice -o cat | grep -F '{marker}'", timeout=60
+          )
+
+      machine.wait_for_unit("multi-user.target")
+      machine.wait_for_unit("sshd.service")
+      machine.succeed(
+          "install -Dm600 ${snakeOilPrivateKey} /root/.ssh/id_rsa",
+          "ssh-keyscan localhost > /root/.ssh/known_hosts",
+      )
+
+      with subtest("wrapper, lock dir and config are in place"):
+          machine.succeed("test -u ${wrapper}")
+          machine.succeed("test -g ${wrapper}")
+          # programs.tlog.users set alice's login shell to the wrapper.
+          machine.succeed("[ \"$(getent passwd alice | cut -d: -f7)\" = ${wrapper} ]")
+          machine.succeed("[ \"$(stat -c %U:%G /run/tlog)\" = tlog:tlog ]")
+          # Unlisted, so recorded users cannot chsh away from recording.
+          machine.fail("grep -F ${wrapper} /etc/shells")
+          conf = json.loads(machine.succeed("cat /etc/tlog/tlog-rec-session.conf"))
+          assert conf["latency"] == 1, conf
+          assert conf["shell"] == "${shell}" and conf["shell"].endswith("/bin/dash"), conf
+
+      with subtest("recorded user cannot pre-create session locks"):
+          # Positive control: su itself works, so the failure below is the lock dir.
+          machine.succeed("su alice -s /bin/sh -c true")
+          machine.fail("su alice -s /bin/sh -c 'touch /run/tlog/session.1.lock'")
+
+      # Each marker is printed via shell arithmetic, so it only appears in the
+      # recording if terminal *output* was captured, not just the typed input.
+
+      with subtest("su - into a recorded user is recorded"):
+          # readlink goes first: dash execs the last command of -c in place,
+          # which would replace the shell whose binary is being checked.
+          rc, out = machine.execute(
+              "su - alice -c 'readlink /proc/$$/exe; echo tlog-su-$((6*7))' 2>&1"
+          )
+          assert rc == 0 and "tlog-su-42" in out, f"rc={rc}: {out}"
+          # The recorded session runs the configured shell.
+          assert "${shell}" in out, out
+          recorded("tlog-su-42")
+
+      with subtest("console login is recorded"):
+          machine.wait_until_tty_matches("1", "login: ")
+          machine.send_chars("alice\n")
+          machine.wait_until_tty_matches("1", "Password: ")
+          machine.send_chars("foobar\n")
+          machine.wait_until_tty_matches("1", "Your session is being recorded")
+          machine.send_chars("echo tlog-tty-$((6*7)); cat /proc/self/sessionid > /tmp/sid\n")
+          # The redirect creates the file before cat writes to it.
+          machine.wait_until_succeeds("test -s /tmp/sid")
+
+          # 4294967295 means unset; all such sessions would share one lock file.
+          sid = machine.succeed("cat /tmp/sid").strip()
+          assert sid.isdigit() and sid != "4294967295", f"bad audit session id: {sid!r}"
+          # tlog records even when it cannot create the lock, so check that the
+          # setuid wrapper really took it, as user tlog.
+          machine.succeed(f"[ \"$(stat -c %U /run/tlog/session.{sid}.lock)\" = tlog ]")
+
+          machine.send_chars("exit\n")
+          recorded("tlog-tty-42")
+
+      with subtest("ssh session with a pty is recorded"):
+          # ssh must not read stdin: in the test driver that is the command channel.
+          machine.succeed("ssh -tt alice@localhost 'echo tlog-pty-$((6*7))' < /dev/null")
+          recorded("tlog-pty-42")
+
+      with subtest("ssh command without a pty is recorded"):
+          machine.succeed("ssh -T alice@localhost 'echo tlog-nopty-$((6*7))' < /dev/null")
+          recorded("tlog-nopty-42")
+
+      with subtest("tlog-play replays a recording from the journal"):
+          rec = json.loads(
+              machine.succeed("journalctl TLOG_USER=alice -o json --grep tlog-pty -n 1")
+          )["TLOG_REC"]
+          # tlog-play spins on stdin EOF, so give it a pipe that stays open.
+          out = machine.succeed(
+              f"bash -c 'timeout 60 tlog-play -M TLOG_REC={rec} < <(sleep 60)'"
+          )
+          assert "tlog-pty-42" in out, out
+    '';
+}
diff --git a/pkgs/by-name/tl/tlog/package.nix b/pkgs/by-name/tl/tlog/package.nix
index 20ed8aada5d4..7995157ef111 100644
--- a/pkgs/by-name/tl/tlog/package.nix
+++ b/pkgs/by-name/tl/tlog/package.nix
@@ -9,6 +9,7 @@
   json_c,
   systemdLibs,
   nix-update-script,
+  nixosTests,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
 }:
 
@@ -95,6 +96,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstallCheck
   '';
 
+  passthru.tests.tlog = nixosTests.tlog.extendNixOS {
+    module.programs.tlog.package = finalAttrs.finalPackage;
+  };
   passthru.updateScript = nix-update-script { };
 
   meta = {
@@ -106,8 +110,9 @@ stdenv.mkDerivation (finalAttrs: {
 
       All tlog binaries refuse to start unless their system-wide
       configuration exists in /etc/tlog (tlog-rec.conf, tlog-rec-session.conf
-      and tlog-play.conf); create them (an empty JSON object `{}` is a valid
-      configuration).
+      and tlog-play.conf). On NixOS, enable `programs.tlog`, which provides
+      these files and the setuid tlog-rec-session wrapper; elsewhere, create
+      them (an empty JSON object `{}` is a valid configuration).
     '';
     homepage = "https://github.com/Scribery/tlog";
     changelog = "https://github.com/Scribery/tlog/releases/tag/${finalAttrs.src.tag}";
