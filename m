From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update dd agent
Date: Fri, 10 Mar 2017 16:06:12 +0000
Message-ID: <23682.c285708925@nixpkgs.nixlore.dev>
In-Reply-To: <23682@nixpkgs.nixlore.dev>
References: <23682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23682#issuecomment-285708925
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the speedy review. @FRidh I kept the two commits format of the PR, both should still work as expected. I removed the older `pythonPackages.docker_1_10` package from being public and embedded in the package lambda's let. Let me know if there are any other changes.

As a last sanity check I did the following:

1. I removed `docker_1_10` from `buildInputs` list in the `dd-agent` package lambda.
```bash
$ dd-agent -h
Traceback (most recent call last):
  File "/nix/store/g4xqhraqc3q78yp2a639v6j9yrbjmpwh-dd-agent-5.11.2/bin/.dd-agent-wrapped", line 13, in <module>
    from config import get_version, initialize_logging  # noqa
  File "/nix/store/g4xqhraqc3q78yp2a639v6j9yrbjmpwh-dd-agent-5.11.2/agent/config.py", line 29, in <module>
    from utils.service_discovery.config import extract_agent_config
  File "/nix/store/g4xqhraqc3q78yp2a639v6j9yrbjmpwh-dd-agent-5.11.2/agent/utils/service_discovery/config.py", line 9, in <module>
    from utils.service_discovery.sd_backend import SD_BACKENDS
  File "/nix/store/g4xqhraqc3q78yp2a639v6j9yrbjmpwh-dd-agent-5.11.2/agent/utils/service_discovery/sd_backend.py", line 9, in <module>
    from utils.service_discovery.sd_docker_backend import SDDockerBackend
  File "/nix/store/g4xqhraqc3q78yp2a639v6j9yrbjmpwh-dd-agent-5.11.2/agent/utils/service_discovery/sd_docker_backend.py", line 10, in <module>
    from docker.errors import NullResource, NotFound
ImportError: No module named docker.errors
?=1 | Error
```
2. Added it back:
```
$ vim pkgs/tools/networking/dd-agent/default.nix
?=0 | OK

$ nix-env -f . -iA dd-agent
replacing old ‘dd-agent-5.11.2’
installing ‘dd-agent-5.11.2’
?=0 | OK

$ dd-agent -h
Please supply a configuration file at /etc/dd-agent/datadog.conf or in the directory where the Agent is currently deployed.
?=3 | Error
```
