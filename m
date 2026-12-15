From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/linux-voice-assistant: init
Date: Tue, 15 Dec 2026 06:58:08 +0000
Message-ID: <602655.patch.2228d2644828@nixpkgs.nixlore.dev>
In-Reply-To: <602655@nixpkgs.nixlore.dev>
References: <602655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602655/commits/2228d26448285f13e06602d9ba1aa66b06416a1d
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  18 ++
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../home-automation/linux-voice-assistant.md  |  80 +++++
 .../home-automation/linux-voice-assistant.nix | 297 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/linux-voice-assistant.nix         |  94 ++++++
 .../li/linux-voice-assistant/package.nix      |   5 +
 8 files changed, 498 insertions(+)
 create mode 100644 nixos/modules/services/home-automation/linux-voice-assistant.md
 create mode 100644 nixos/modules/services/home-automation/linux-voice-assistant.nix
 create mode 100644 nixos/tests/linux-voice-assistant.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 0d3767a0d5c3..7eca570097cd 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -20,6 +20,24 @@
   "module-services-jellystat-troubleshooting": [
     "index.html#module-services-jellystat-troubleshooting"
   ],
+  "module-services-linux-voice-assistant": [
+    "index.html#module-services-linux-voice-assistant"
+  ],
+  "module-services-linux-voice-assistant-audio": [
+    "index.html#module-services-linux-voice-assistant-audio"
+  ],
+  "module-services-linux-voice-assistant-audio-session": [
+    "index.html#module-services-linux-voice-assistant-audio-session"
+  ],
+  "module-services-linux-voice-assistant-audio-system-wide": [
+    "index.html#module-services-linux-voice-assistant-audio-system-wide"
+  ],
+  "module-services-linux-voice-assistant-basic-usage": [
+    "index.html#module-services-linux-voice-assistant-basic-usage"
+  ],
+  "module-services-linux-voice-assistant-wake-words": [
+    "index.html#module-services-linux-voice-assistant-wake-words"
+  ],
   "module-services-mesh-llm": [
     "index.html#module-services-mesh-llm"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..e1ddcea2df01 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -14,6 +14,8 @@
 
 - [LiberaForms](https://liberaforms.org), a libre software tool for creating online forms. Available as [services.liberaforms](#opt-services.liberaforms.enable).
 
+- [Linux Voice Assistant](https://github.com/OHF-Voice/linux-voice-assistant), a voice satellite for Home Assistant that speaks the ESPHome protocol. Available as [services.linux-voice-assistant](#opt-services.linux-voice-assistant.enable).
+
 - [RPCS3](https://rpcs3.net), a PlayStation 3 emulator and debugger. Available as [programs.rpcs3](#opt-programs.rpcs3.enable). It also raises the hard `memlock` limit so RPCS3 can lock the 2 GiB it requests on startup.
 
 ## Backward Incompatibilities {#sec-release-27.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8640bb985aac..010b07f2931e 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -782,6 +782,7 @@
   ./services/home-automation/home-assistant-matter-hub.nix
   ./services/home-automation/home-assistant.nix
   ./services/home-automation/homebridge.nix
+  ./services/home-automation/linux-voice-assistant.nix
   ./services/home-automation/matter-server.nix
   ./services/home-automation/matterjs-server.nix
   ./services/home-automation/openthread-border-router.nix
diff --git a/nixos/modules/services/home-automation/linux-voice-assistant.md b/nixos/modules/services/home-automation/linux-voice-assistant.md
new file mode 100644
index 000000000000..03b30a83bcdb
--- /dev/null
+++ b/nixos/modules/services/home-automation/linux-voice-assistant.md
@@ -0,0 +1,80 @@
+# Linux Voice Assistant {#module-services-linux-voice-assistant}
+
+[Linux Voice Assistant](https://github.com/OHF-Voice/linux-voice-assistant) is a voice satellite for Home Assistant that speaks the ESPHome protocol.
+
+## Basic usage {#module-services-linux-voice-assistant-basic-usage}
+
+```nix
+{
+  services.linux-voice-assistant = {
+    enable = true;
+    name = "Kitchen";
+    openFirewall = true;
+  };
+}
+```
+
+Home Assistant discovers the device via mDNS, or you can add it manually using the port set in `services.linux-voice-assistant.port`.
+
+## Audio setup {#module-services-linux-voice-assistant-audio}
+
+The service records and plays audio through a PulseAudio-compatible sound server, which is not configured by the module.
+It has to be reachable by the service user.
+
+### System-wide sound server {#module-services-linux-voice-assistant-audio-system-wide}
+
+Run PulseAudio or PipeWire system-wide, add the service user to the group that grants access to it, and point the service at the socket:
+
+```nix
+{
+  services.pipewire = {
+    enable = true;
+    systemWide = true;
+    pulse.enable = true;
+  };
+
+  users.users.linux-voice-assistant.extraGroups = [ "pipewire" ];
+  # With a system-wide PulseAudio, use the `pulse-access` group instead.
+
+  systemd.services.linux-voice-assistant.environment.PULSE_SERVER = "unix:/run/pulse/native";
+}
+```
+
+### Sound server of a desktop session {#module-services-linux-voice-assistant-audio-session}
+
+To use the sound server of a user session, run the service as that user and point it at the user's socket:
+
+```nix
+{
+  services.linux-voice-assistant.user = "alice";
+
+  systemd.services.linux-voice-assistant.environment.PULSE_SERVER =
+    "unix:/run/user/1000/pulse/native";
+}
+```
+
+Replace `1000` with the uid of `alice`.
+The socket only exists while the user has a session or lingering is enabled (`users.users.alice.linger = true`).
+Until then the service keeps restarting.
+
+## Wake words {#module-services-linux-voice-assistant-wake-words}
+
+Home Assistant comes with a number of bundled wake words and installs them on all satellites.
+To use custom wake words on a satellite, configure them in `services.linux-voice-assistant.wakeWords` by providing the `model` and `manifest`.
+This disables the bundled wake words, unless you specifically add an entry for them here.
+
+In the example below, `hey_jarvis` is a bundled wake word, and `computer` is a custom one.
+
+```nix
+{
+  services.linux-voice-assistant = {
+    wakeWords = {
+      hey_jarvis = { };
+      computer = {
+        model = ./computer.tflite;
+        manifest = ./computer.json;
+      };
+    };
+  };
+}
+```
diff --git a/nixos/modules/services/home-automation/linux-voice-assistant.nix b/nixos/modules/services/home-automation/linux-voice-assistant.nix
new file mode 100644
index 000000000000..056c7011fb38
--- /dev/null
+++ b/nixos/modules/services/home-automation/linux-voice-assistant.nix
@@ -0,0 +1,297 @@
+{
+  config,
+  lib,
+  utils,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.linux-voice-assistant;
+  stateDir = "/var/lib/linux-voice-assistant";
+  bundledWakeWords = "${cfg.package}/${pkgs.python3.sitePackages}/wakewords/internal";
+in
+{
+  options.services.linux-voice-assistant = {
+    enable = lib.mkEnableOption "Linux Voice Assistant, a voice satellite for Home Assistant that speaks the ESPHome protocol";
+
+    package = lib.mkPackageOption pkgs "linux-voice-assistant" { };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "linux-voice-assistant";
+      description = ''
+        User to run Linux Voice Assistant as.
+        The user is only created if it keeps its default value.
+        It needs access to a PulseAudio-compatible sound server, see [](#module-services-linux-voice-assistant-audio).
+      '';
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "linux-voice-assistant";
+      description = "Group to run Linux Voice Assistant as.";
+    };
+
+    name = lib.mkOption {
+      type = lib.types.str;
+      default = config.networking.hostName;
+      defaultText = lib.literalExpression "config.networking.hostName";
+      example = "Kitchen";
+      description = "Name of the device in Home Assistant.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 6053;
+      description = "Port of the ESPHome API that Home Assistant connects to.";
+    };
+
+    audioInputDevice = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "USB";
+      description = ''
+        Name, or part of the name, of the microphone to use.
+        If `null`, the default input of the sound server is used.
+        Run `linux-voice-assistant --list-input-devices` as the service user to list the available devices.
+      '';
+    };
+
+    audioOutputDevice = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "pulse/alsa_output.usb-example.analog-stereo";
+      description = ''
+        mpv name of the output device for responses and sounds.
+        If `null`, the default output of the sound server is used.
+        Run `linux-voice-assistant --list-output-devices` as the service user to list the available devices.
+      '';
+    };
+
+    wakeWords = lib.mkOption {
+      type = lib.types.attrsOf (
+        lib.types.submodule {
+          options = {
+            model = lib.mkOption {
+              type = lib.types.nullOr lib.types.path;
+              default = null;
+              example = lib.literalExpression "./computer.tflite";
+              description = ''
+                The `.tflite` model file of a custom wake word.
+                If `null`, the bundled wake word with the same name is used.
+              '';
+            };
+
+            manifest = lib.mkOption {
+              type = lib.types.nullOr lib.types.path;
+              default = null;
+              example = lib.literalExpression "./computer.json";
+              description = ''
+                The `.json` manifest of a custom wake word, whose `model` entry is the file name the model is stored as.
+                If `null`, the manifest of the bundled wake word with the same name is used.
+                Required if `model` is set.
+              '';
+            };
+
+            engine = lib.mkOption {
+              type = lib.types.enum [
+                "microwakeword"
+                "openwakeword"
+              ];
+              default = "microwakeword";
+              description = "Engine of the wake word.";
+            };
+          };
+        }
+      );
+      default = { };
+      example = lib.literalExpression ''
+        {
+          hey_jarvis = { };
+          computer = {
+            model = ./computer.tflite;
+            manifest = ./computer.json;
+          };
+        }
+      '';
+      description = ''
+        The wake words that Home Assistant offers.
+        The attribute name is the file name of the manifest without `.json`, for example `okay_nabu`, or `hey_jarvis_v0.1`.
+        If empty, all bundled wake words are offered.
+        Otherwise only the specified ones are offered, plus the ones that Home Assistant downloads.
+        Until a wake word is chosen in Home Assistant, the one from `--wake-model` (default `okay_nabu`) is active, falling back to `okay_nabu` and then to any available one.
+        Set another with `extraArgs = [ "--wake-model" "hey_jarvis" ]`.
+        Only used if [](#opt-services.linux-voice-assistant.wakeWordRootDir) is not set.
+      '';
+    };
+
+    wakeWordRootDir = lib.mkOption {
+      type = lib.types.path;
+      default =
+        if cfg.wakeWords == { } then
+          pkgs.linkFarm "linux-voice-assistant-wake-words" {
+            internal = bundledWakeWords;
+            downloaded = "${stateDir}/downloaded";
+            custom = "${stateDir}/custom";
+          }
+        else
+          pkgs.runCommand "linux-voice-assistant-wake-words" { nativeBuildInputs = [ pkgs.jq ]; } ''
+            mkdir -p $out/{internal,custom}/{microwakeword,openwakeword}
+            ln -s ${stateDir}/downloaded $out/downloaded
+            ln -s ${bundledWakeWords}/microwakeword/stop.{json,tflite} $out/internal/microwakeword
+            ${lib.concatMapAttrsStringSep "\n" (
+              id: ww:
+              let
+                manifest =
+                  if ww.manifest != null then ww.manifest else "${bundledWakeWords}/${ww.engine}/${id}.json";
+                dir = "$out/${if ww.model != null then "custom" else "internal"}/${ww.engine}";
+              in
+              ''
+                [ -e ${manifest} ] || { echo "services.linux-voice-assistant.wakeWords.${id}: no bundled ${ww.engine} model named ${id}" >&2; exit 1; }
+                model=$(jq -r .model ${manifest})
+                ln -s ${
+                  if ww.model != null then ww.model else "${bundledWakeWords}/${ww.engine}/$model"
+                } ${dir}/$model
+                ln -s ${manifest} ${dir}/${id}.json
+              ''
+            ) cfg.wakeWords}
+          '';
+      example = "/var/lib/linux-voice-assistant/wake-words";
+      defaultText = lib.literalMD "the bundled wake words, or the ones from `wakeWords`, plus `downloaded` (and `custom`, if `wakeWords` is empty) from the state directory";
+      description = ''
+        Root directory of the wake word layout, with the subdirectories `internal`, `downloaded` and `custom`, each containing `microwakeword` and `openwakeword`.
+        Overriding it replaces the wake word files that [](#opt-services.linux-voice-assistant.wakeWords) would provide.
+        Wake words that Home Assistant offers are downloaded to `downloaded/microwakeword`, which must be writable by the service user.
+        The service can only write below `/var/lib/linux-voice-assistant`. Other locations must be added to `systemd.services.linux-voice-assistant.serviceConfig.ReadWritePaths`.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the firewall for the ESPHome API port and for mDNS (UDP port 5353), which Home Assistant uses to discover the device.
+      '';
+    };
+
+    extraArgs = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
+      default = [ ];
+      example = [
+        "--wake-model"
+        "hey_jarvis"
+      ];
+      description = ''
+        Extra arguments to pass to `linux-voice-assistant`.
+
+        See `linux-voice-assistant --help` for the available options.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    assertions = lib.mapAttrsToList (id: ww: {
+      assertion = ww.model != null -> ww.manifest != null;
+      message = "`services.linux-voice-assistant.wakeWords.${id}.manifest` must be set because `model` is.";
+    }) cfg.wakeWords;
+
+    users.users = lib.mkIf (cfg.user == "linux-voice-assistant") {
+      linux-voice-assistant = {
+        isSystemUser = true;
+        description = "Linux Voice Assistant daemon user";
+        inherit (cfg) group;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "linux-voice-assistant") {
+      linux-voice-assistant = { };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+      allowedUDPPorts = [ 5353 ];
+    };
+
+    systemd.services.linux-voice-assistant = {
+      description = "Linux Voice Assistant";
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [
+        "network-online.target"
+        "sound.target"
+      ];
+      serviceConfig = {
+        ExecStart = utils.escapeSystemdExecArgs (
+          [
+            (lib.getExe cfg.package)
+            "--name"
+            cfg.name
+            "--port"
+            (toString cfg.port)
+            "--preferences-file"
+            "${stateDir}/preferences.json"
+            "--wake-word-root-dir"
+            cfg.wakeWordRootDir
+          ]
+          ++ lib.optionals (cfg.audioInputDevice != null) [
+            "--audio-input-device"
+            cfg.audioInputDevice
+          ]
+          ++ lib.optionals (cfg.audioOutputDevice != null) [
+            "--audio-output-device"
+            cfg.audioOutputDevice
+          ]
+          ++ cfg.extraArgs
+        );
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = [
+          "linux-voice-assistant"
+          "linux-voice-assistant/downloaded/microwakeword"
+          "linux-voice-assistant/downloaded/openwakeword"
+          "linux-voice-assistant/custom/microwakeword"
+          "linux-voice-assistant/custom/openwakeword"
+        ];
+        # Exits at startup if no network interface is up yet.
+        Restart = "always";
+        RestartSec = 5;
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = false; # Breaks onnxruntime and the TFLite runtime.
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProcSubset = "all"; # Native libraries parse `/proc/cpuinfo`.
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = "read-only"; # A per-user sound server socket lives below `/run/user`.
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@privileged"
+        ];
+        UMask = "0077";
+      };
+    };
+  };
+
+  meta.doc = ./linux-voice-assistant.md;
+  meta.maintainers = with lib.maintainers; [ charludo ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e4a285debfab..94e7146899c6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1061,6 +1061,7 @@ in
   linkding-postgres = runTest ./web-apps/linkding-postgres.nix;
   linkwarden = runTest ./web-apps/linkwarden.nix;
   linux-builder-vz-store-gc = runTest ./linux-builder-vz-store-gc.nix;
+  linux-voice-assistant = runTest ./linux-voice-assistant.nix;
   listmonk = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./listmonk.nix { };
   litellm = runTest ./litellm.nix;
   litestream = runTest ./litestream.nix;
diff --git a/nixos/tests/linux-voice-assistant.nix b/nixos/tests/linux-voice-assistant.nix
new file mode 100644
index 000000000000..e5e81be1ff63
--- /dev/null
+++ b/nixos/tests/linux-voice-assistant.nix
@@ -0,0 +1,94 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "linux-voice-assistant";
+  meta.maintainers = with lib.maintainers; [ charludo ];
+
+  nodes = {
+    machine =
+      { config, ... }:
+      let
+        okayNabu = "${config.services.linux-voice-assistant.package}/${pkgs.python3.sitePackages}/wakewords/internal/microwakeword/okay_nabu";
+      in
+      {
+        services.pulseaudio = {
+          enable = true;
+          systemWide = true;
+          extraConfig = "load-module module-null-sink";
+        };
+
+        services.linux-voice-assistant = {
+          enable = true;
+          name = "Kitchen";
+          openFirewall = true;
+          # LVA advertises the address of the default-route interface, which is the unreachable QEMU NAT one.
+          extraArgs = [
+            "--network-interface"
+            "eth1"
+            "--wake-model"
+            "hey_jarvis"
+            "--wake-model-2"
+            "computer"
+          ];
+          audioInputDevice = "Null Output";
+          wakeWords = {
+            hey_jarvis = { };
+            computer = {
+              model = "${okayNabu}.tflite";
+              manifest = pkgs.runCommand "computer.json" { nativeBuildInputs = [ pkgs.jq ]; } ''
+                jq '.wake_word = "Computer" | .model = "computer.tflite"' \
+                  ${okayNabu}.json > $out
+              '';
+            };
+          };
+        };
+
+        systemd.services.pulseaudio.wantedBy = [ "multi-user.target" ];
+        users.users.linux-voice-assistant.extraGroups = [ "pulse-access" ];
+        systemd.services.linux-voice-assistant.environment.PULSE_SERVER = "unix:/run/pulse/native";
+      };
+
+    client = { };
+  };
+
+  testScript = # python
+    ''
+      start_all()
+      machine.wait_for_unit("linux-voice-assistant.service")
+      machine.wait_until_succeeds("ss --listening --tcp --numeric | grep -q :6053")
+      machine.wait_for_file("/var/lib/linux-voice-assistant/preferences.json")
+      machine.succeed("systemctl show -p NRestarts --value linux-voice-assistant.service | grep -qx 0")
+
+      client.wait_for_unit("multi-user.target")
+      client.wait_until_succeeds("${
+        pkgs.writers.writePython3 "check-linux-voice-assistant"
+          { libraries = [ pkgs.python3Packages.aioesphomeapi ]; }
+          # python
+          ''
+            import asyncio
+
+            from aioesphomeapi import APIClient
+
+
+            async def main():
+                client = APIClient("machine", 6053, None)
+                await asyncio.wait_for(client.connect(login=True), 10)
+
+                info = await asyncio.wait_for(client.device_info(), 10)
+                assert info.friendly_name == "Kitchen", info
+
+                config = await client.get_voice_assistant_configuration(timeout=10)
+                available = sorted(ww.id for ww in config.available_wake_words)
+                expected = ["Custom - MWW - Computer", "Internal - MWW - Hey Jarvis"]
+                assert available == expected, available
+                active = sorted(config.active_wake_words)
+                assert active == expected, active
+
+                await client.disconnect()
+
+
+            asyncio.run(main())
+          ''
+      }")
+    '';
+}
diff --git a/pkgs/by-name/li/linux-voice-assistant/package.nix b/pkgs/by-name/li/linux-voice-assistant/package.nix
index 3dacc311f98a..69139b017a9b 100644
--- a/pkgs/by-name/li/linux-voice-assistant/package.nix
+++ b/pkgs/by-name/li/linux-voice-assistant/package.nix
@@ -2,6 +2,7 @@
   fetchFromGitHub,
   iproute2,
   lib,
+  nixosTests,
   python3Packages,
   which,
 }:
@@ -69,6 +70,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   pythonImportsCheck = [ "linux_voice_assistant" ];
 
+  passthru.tests = {
+    inherit (nixosTests) linux-voice-assistant;
+  };
+
   meta = {
     description = "Linux voice assistant for Home Assistant using the ESPHome protocol";
     homepage = "https://github.com/OHF-Voice/linux-voice-assistant";
