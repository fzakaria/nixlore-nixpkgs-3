From: "Kyle Anderson" <24831484+kylekanderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/yerd: init module
Date: Mon, 28 Dec 2026 18:15:40 +0000
Message-ID: <608596.patch.c929a1f00593@nixpkgs.nixlore.dev>
In-Reply-To: <608596@nixpkgs.nixlore.dev>
References: <608596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608596/commits/c929a1f00593c94fcdfa36d5a153e3fbabadd4f8
X-GitHub-Login: kylekanderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/programs/yerd.nix               | 117 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/yerd.nix                          |  84 +++++++++++++
 5 files changed, 205 insertions(+)
 create mode 100644 nixos/modules/programs/yerd.nix
 create mode 100644 nixos/tests/yerd.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 7fa59c511a97..f6f352727c6e 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -28,6 +28,8 @@
 
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
+- [Yerd](https://yerd.app), a local PHP development environment with `.test` domains and trusted HTTPS. Available as [programs.yerd](#opt-programs.yerd.enable).
+
 - [makima](https://github.com/cyber-sushi/makima), a daemon to remap keyboards, mice, controllers and tablets. Available as [services.makima](#opt-services.makima.enable).
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 27a7e6fa98b7..e23b38360759 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -408,6 +408,7 @@
   ./programs/xwayland.nix
   ./programs/yazi.nix
   ./programs/ydotool.nix
+  ./programs/yerd.nix
   ./programs/yubikey-manager.nix
   ./programs/yubikey-touch-detector.nix
   ./programs/zmap.nix
diff --git a/nixos/modules/programs/yerd.nix b/nixos/modules/programs/yerd.nix
new file mode 100644
index 000000000000..21a7316aec90
--- /dev/null
+++ b/nixos/modules/programs/yerd.nix
@@ -0,0 +1,117 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.yerd;
+in
+{
+  meta.maintainers = with lib.maintainers; [ kylekanderson ];
+
+  options.programs.yerd = {
+    enable = lib.mkEnableOption "" // {
+      description = ''
+        Whether to enable Yerd, a local PHP development environment that serves
+        projects on `.test` domains.
+
+        This replaces {command}`yerd elevate`, which writes to paths that NixOS
+        manages. It has these effects on the whole system:
+
+        - All users can listen on port 80 and higher, because the daemon runs
+          without root rights
+          ({option}`boot.kernel.sysctl."net.ipv4.ip_unprivileged_port_start"`).
+        - {option}`services.resolved.enable` is set, and `systemd-resolved` sends
+          names below {option}`programs.yerd.tld` to the daemon.
+        - {option}`programs.nix-ld.enable` is set, because Yerd downloads prebuilt
+          PHP, Node.js and database binaries.
+        - {file}`~/.local/share/yerd/bin` is added to the `PATH` of each user.
+      '';
+    };
+
+    package = lib.mkPackageOption pkgs "yerd" { };
+
+    tld = lib.mkOption {
+      type = lib.types.str;
+      default = "test";
+      example = "localdev";
+      description = "Top-level domain of the sites. It must match `tld` in {file}`yerd.toml`.";
+    };
+
+    dnsPort = lib.mkOption {
+      type = lib.types.port;
+      default = 1053;
+      description = "Port of Yerd's DNS responder. It must match `dns_port` in {file}`yerd.toml`.";
+    };
+
+    caCertificate = lib.mkOption {
+      type = lib.types.nullOr lib.types.path;
+      default = null;
+      example = lib.literalExpression "./yerd-ca.crt";
+      description = ''
+        Public certificate of the local certificate authority, which the system
+        then trusts. The daemon creates it on its first start: copy
+        {file}`~/.local/share/yerd/ca.cert.pem` into your configuration.
+
+        ::: {.warning}
+        Do not copy the private key, {file}`ca.key.pem`. All users can read the
+        Nix store.
+        :::
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    # The commands that Yerd manages: php, composer and node.
+    environment.extraInit = ''
+      export PATH="$HOME/.local/share/yerd/bin:$PATH"
+    '';
+
+    programs.nix-ld.enable = true;
+
+    boot.kernel.sysctl."net.ipv4.ip_unprivileged_port_start" = lib.mkDefault 80;
+
+    services.resolved = {
+      enable = true;
+      # Yerd looks for this file name to report that the resolver is installed.
+      dnsDelegates."yerd-${cfg.tld}".Delegate = {
+        DNS = "127.0.0.1:${toString cfg.dnsPort}";
+        Domains = [ "~${cfg.tld}" ];
+      };
+    };
+
+    security.pki.certificateFiles = lib.optional (cfg.caCertificate != null) cfg.caCertificate;
+
+    # The prebuilt PHP cannot create keys without this file.
+    environment.etc."ssl/openssl.cnf".source = lib.mkDefault "${pkgs.openssl.out}/etc/ssl/openssl.cnf";
+
+    systemd.user.services.yerd = {
+      description = "Yerd local PHP development daemon";
+      wantedBy = [ "default.target" ];
+      unitConfig.ConditionUser = "!@system"; # not for the login screen
+      environment = {
+        # The php and node commands link to this path, so it must not change
+        # when the package does.
+        YERD_CLI = "/run/current-system/sw/bin/yerd";
+        # Sites and tools run programs of the user. certutil adds the CA to the
+        # browsers.
+        PATH = lib.mkForce (
+          lib.concatStringsSep ":" [
+            (lib.makeBinPath [ pkgs.nssTools ])
+            "%h/.local/share/yerd/bin"
+            "/run/wrappers/bin"
+            "/etc/profiles/per-user/%u/bin"
+            "/run/current-system/sw/bin"
+          ]
+        );
+      };
+      serviceConfig = {
+        ExecStart = "${lib.getExe' cfg.package "yerdd"} serve";
+        Restart = "on-failure";
+      };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7a49c26188bd..7a795fbcba19 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -2109,6 +2109,7 @@ in
   ydotool = import ./ydotool.nix {
     inherit lib runTest;
   };
+  yerd = runTest ./yerd.nix;
   yggdrasil = runTest ./yggdrasil.nix;
   yopass = import ./web-apps/yopass.nix { inherit pkgs runTest; };
   your_spotify = runTest ./your_spotify.nix;
diff --git a/nixos/tests/yerd.nix b/nixos/tests/yerd.nix
new file mode 100644
index 000000000000..84155d49454a
--- /dev/null
+++ b/nixos/tests/yerd.nix
@@ -0,0 +1,84 @@
+# The machine has no network, so it has no PHP: the site answers with an error,
+# but curl fails before that if it does not trust the certificate.
+{ lib, pkgs, ... }:
+
+let
+  # The daemon creates its CA on the first start. Do that here, so that the
+  # machine can trust the certificate.
+  ca = pkgs.runCommand "yerd-test-ca" { nativeBuildInputs = [ pkgs.yerd ]; } ''
+    export HOME=$PWD/home XDG_RUNTIME_DIR=$PWD/run
+    mkdir -p $HOME $out
+    mkdir -m 700 $XDG_RUNTIME_DIR
+    yerdd serve &
+    daemon=$!
+    for _ in $(seq 300); do
+      yerd ping && break
+      sleep 0.1
+    done
+    cp $HOME/.local/share/yerd/ca.{cert,key}.pem $out/
+    kill $daemon
+    wait $daemon || true
+  '';
+in
+{
+  name = "yerd";
+  meta.maintainers = with lib.maintainers; [ kylekanderson ];
+
+  nodes.machine = {
+    programs.yerd = {
+      enable = true;
+      caCertificate = "${ca}/ca.cert.pem";
+    };
+    environment.systemPackages = [ pkgs.curl ];
+    users.users.alice = {
+      isNormalUser = true;
+      uid = 1000;
+    };
+  };
+
+  testScript = ''
+    def alice(command):
+        return f"su - alice -c 'XDG_RUNTIME_DIR=/run/user/1000 {command}'"
+
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed(
+        "install -d -o alice -g users /home/alice/.local /home/alice/.local/share",
+        "install -d -o alice -g users /home/alice/.local/share/yerd",
+        "install -o alice -g users -m 644 ${ca}/ca.cert.pem /home/alice/.local/share/yerd/",
+        "install -o alice -g users -m 600 ${ca}/ca.key.pem /home/alice/.local/share/yerd/",
+        "install -d -o alice -g users /home/alice/sites /home/alice/sites/hello",
+        "echo hello from yerd > /home/alice/sites/hello/index.html",
+    )
+
+    with subtest("the service starts for a normal user"):
+        machine.succeed("loginctl enable-linger alice")
+        machine.wait_until_succeeds(alice("yerd ping"), timeout=60)
+        machine.succeed(alice("systemctl --user is-active yerd"))
+
+    with subtest("the daemon has ports 80 and 443"):
+        machine.wait_for_open_port(80)
+        machine.wait_for_open_port(443)
+
+    with subtest("systemd-resolved sends only .test to Yerd"):
+        machine.succeed("resolvectl query hello.test | grep -F 127.0.0.1")
+        machine.fail("timeout 5 resolvectl query hello.example")
+
+    with subtest("Yerd accepts what the system supplies"):
+        status = machine.succeed(alice("yerd status"))
+        print(status)
+        assert "trusted: yes" in status, "the CA is not trusted"
+        assert "installed: yes" in status, "the resolver is not installed"
+        elevate = machine.succeed("env SUDO_UID=1000 yerd elevate")
+        print(elevate)
+        provided = elevate.count("already provided by the system configuration")
+        assert provided == 3, f"{provided} of 3 settings are provided by the system"
+
+    with subtest("the system trusts the certificate of a site"):
+        machine.succeed(alice("yerd park /home/alice/sites"), alice("yerd secure hello"))
+        print(machine.succeed("curl -sSi --max-time 20 https://hello.test/ | tee /dev/stderr | grep -i \"^server: yerd\""))
+
+    with subtest("the commands of Yerd are on the PATH"):
+        path = machine.succeed("su - alice -c 'echo $PATH'")
+        assert "/home/alice/.local/share/yerd/bin" in path, path
+  '';
+}
