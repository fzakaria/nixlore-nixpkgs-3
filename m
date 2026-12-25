From: "Malc832" <Malc832@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: open-webui 0.14.1
Date: Fri, 25 Dec 2026 19:04:46 +0000
Message-ID: <607338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607338
X-GitHub-Login: Malc832
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

26.11

### Steps to reproduce

Hi , open-webui 0.14.1 fails to build.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Last 25 log lines:
       > ------------------------------ Captured log call -------------------------------
       > ERROR    opentelemetry.instrumentation.instrumentor:instrumentor.py:108 DependencyConflict: requested: "sqlalchemy >= 1.0.0, < 2.1.0" but found: "sqlalchemy 2.1.10"
       > INFO     sqlalchemy.engine.Engine:base.py:2698 BEGIN (implicit)
       > INFO     sqlalchemy.engine.Engine:base.py:1868 SELECT  1;
       > INFO     sqlalchemy.engine.Engine:base.py:1927 [generated in 0.00017s] ()
       > WARNING  opentelemetry.instrumentation.instrumentor:instrumentor.py:132 Attempting to uninstrument while already uninstrumented
       > =============================== warnings summary ===============================
       > ../../../../nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/cacheprovider.py:487
       >   /nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/cacheprovider.py:487: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/nodeids: [Errno 13] Permission denied: '/build/source/pytest-cache-files-yg7qoju2'
       >     config.cache.set("cache/nodeids", sorted(str(n) for n in self.cached_nodeids))
       >
       > ../../../../nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/cacheprovider.py:439
       >   /nix/store/pj1jrpvasywq3wgdjs296hxrrg62iw14-python3.14-pytest-9.2.0/lib/python3.14/site-packages/_pytest/cacheprovider.py:439: PytestCacheWarning: could not create cache path /build/source/.pytest_cache/v/cache/lastfailed: [Errno 13] Permission denied: '/build/source/pytest-cache-files-ii26hu2j'
       >     config.cache.set("cache/lastfailed", current_lastfailed)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > SKIPPED [1] tests/test_sqlalchemy.py:124: only run async tests for 1.4
       > SKIPPED [1] tests/test_sqlalchemy.py:375: only run async tests for 1.4
       > SKIPPED [1] tests/test_sqlalchemy.py:406: only run async tests for 1.4
       > SKIPPED [1] tests/test_sqlalchemy.py:483: only run async tests for 1.4
       > SKIPPED [1] tests/test_sqlalchemy.py:444: only run async tests for 1.4
       > SKIPPED [1] tests/test_sqlalchemy.py:524: only run async tests for 1.4
       > SKIPPED [1] tests/test_sqlalchemy.py:670: only run async tests for 1.4
       > ============= 37 failed, 22 passed, 7 skipped, 2 warnings in 2.09s =============
       For full logs, run:
         nix log /nix/store/63wdp4dfk7rcnc4qdcc4p7r3f0qd3cs0-python3.14-opentelemetry-instrumentation-sqlalchemy-0.64b0.drv
error: Cannot build '/nix/store/zj15alx1m48hri10l3aqajcbv8bh8wkm-open-webui-0.14.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ia0a76rxk2z55iyp1w7wi5msbd6calnq-open-webui-0.14.1
         /nix/store/ilsawv6a8qfdawiadarbs3x7dsx3g5j0-open-webui-0.14.1-dist
error: Cannot build '/nix/store/d2nqxvm9kgdl3y8rvp0pclm17kcryr7j-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0lk66k6ph56hmnfgdh5rp2n69icvyhby-system-path
error: Cannot build '/nix/store/gary4ysf4rqs5grvgn2nm8p7yys5r6vi-nixos-system-Malc-nixos-26.11.3468.a70507a5bf7d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jv1m9ffhzjnhp9q2nvki14spcnf5k7k2-nixos-system-Malc-nixos-26.11.3468.a70507a5bf7d
╭─  nixos-system-Malc-nixos-26.11.3468.a70507a5bf7d  dependency failed
│  ├─  system-path  dependency failed
│  │  ╰─  open-webui-0.14.1  dependency failed
│  │     ├─  python3.14-opentelemetry-instrumentation-sqlalchemy-0.64b0  failed
│  │     ╰─  python3.14-chromadb-1.5.9
│  ├─  etc
│  │  ├─  user-units
│  │  │  ╰─  unit-dbus-broker.service
│  │  │     ╰─  X-Restart-Triggers-dbus-broker
│  │  ├─  system-units
│  │  │  ├─  unit-dbus-broker.service
│  │  │  ├─  unit-polkit.service
│  │  │  │  ╰─  X-Restart-Triggers-polkit
│  │  │  ├─  unit-accounts-daemon.service
│  │  │  ├─  unit-llama-server.service
│  │  │  ╰─  unit-open-webui.service
│  │  │     ╰─  open-webui-0.14.1
│  │  │        ╰─  open-webui-frontend-0.14.1  5s
│  │  ├─  crontabs
│  │  │  ╰─  system-crontab
│  │  ╰─  dbus-1
│  ╰─  activate
┕━ Exited with 4 failed build(s) after 20s
Error: Command exited with status ExitStatus(Exited(1))

Context:
  0: Failed to build configuration
     at crates/nh-nixos/src/nixos.rs:817:6

Location:
  crates/nh-core/src/command.rs:955:7
```
### Additional context

_No response_

### System metadata

Base : 26.11 , Package pulling from nix-unstable
Here is the module config :

{ config, pkgs, lib, ... }:
let
  gatewayUser = "malc";
  llamaServerPort = 18789;
  llamaServerUrl = "http://127.0.0.1:${toString llamaServerPort}";

  modelPath = "/home/malc/models/qwen4_35b-a3b-q4_K_M.gguf";
  mmprojPath = "/home/malc/models/mmproj-F16.gguf";
  unstablePkgs = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz") {
    inherit (config.nixpkgs) config;
    overlays = [ ];
  };
in
{

  systemd.services.llama-server = {
    description = "llama.cpp OpenAI-compatible server";
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" ];

    serviceConfig = {
      Type = "simple";
      User = "${gatewayUser}";
      ExecStart = lib.escapeShellArgs [
        "${unstablePkgs.llama-cpp-rocm}/bin/llama-server"
        "--host" "127.0.0.1"
        "--port" "${toString llamaServerPort}"
        "--model" "${modelPath}"
        "--mmproj" "${mmprojPath}"
        "--alias" "qwen4_35b-a3b-q4_K_M"
        "--ctx-size" "230000"
        "--n-gpu-layers" "14"
        "--flash-attn" "auto"
        "--parallel" "1"
        "--sleep-idle-seconds" "900"
        "--cors-origins" "*"
        # repetition control
        "--temp" "0.7"
        "--top-k" "40"
        "--top-p" "0.9"
        "--min-p" "0.05"
        "--repeat-penalty" "1.1"
        "--repeat-last-n" "64"
        "--presence-penalty" "0.1"
        "--frequency-penalty" "0.1"
        # Explicit sampler order — penalties first, temperature last
        "--samplers" "penalties;top_n_sigma;top_k;typ_p;top_p;min_p;xtc;temperature"
        # Increase max output to prevent mid-word truncation
        "--n-predict" "4096"
      ];
      Restart = "always";
      RestartSec = 5;
    };

    environment = {
      ROCR_VISIBLE_DEVICES = "0";
      HSA_OVERRIDE_GFX_VERSION = "12.0.1";
    };
  };

  hardware.graphics.extraPackages = with pkgs; [ rocmPackages.clr.icd ];

  environment.systemPackages = [
    unstablePkgs.ollama-rocm
    unstablePkgs.llama-cpp-rocm
    # unstablePkgs.whisper-cpp-vulkan
    # unstablePkgs.aider-chat-full
    unstablePkgs.open-webui
    # unstablePkgs.open-terminal
  ];

  services.open-webui = {
    enable = true;
    port = 8081;
    environment = {
      OPENAI_API_BASE_URL = "${llamaServerUrl}/v1";
      OPENAI_API_KEY = "not-needed";
    };
  };
}

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607338
