From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Declarative containers run as one-shot always restart despite positive exit status
Date: Sat, 09 Nov 2019 14:31:51 +0000
Message-ID: <73114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73114
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I have a Docker container that does a thing and returns 0 if it successfully did it.
Now I want to use it in NixOs via Declarative Docker containers but this is what I get in my journalctl after declaring it:
```
Nov 09 15:20:20 PLATON systemd[1]: Starting docker-test.service...
Nov 09 15:20:21 PLATON docker[29080]: Error: No such container: docker-test.service
Nov 09 15:20:21 PLATON systemd[1]: Started docker-test.service.
Nov 09 15:20:21 PLATON docker[29187]: Error response from daemon: No such container: docker-test.service
Nov 09 15:20:21 PLATON systemd[1]: docker-test.service: Control process exited, code=exited, status=1/FAILURE
Nov 09 15:20:21 PLATON docker[29196]: Error: No such container: docker-test.service
Nov 09 15:20:21 PLATON systemd[1]: docker-test.service: Failed with result 'exit-code'.
Nov 09 15:20:21 PLATON systemd[1]: docker-test.service: Service RestartSec=100ms expired, scheduling restart.
Nov 09 15:20:21 PLATON systemd[1]: docker-test.service: Scheduled restart job, restart counter is at 1.
Nov 09 15:20:21 PLATON systemd[1]: Stopped docker-test.service.
Nov 09 15:20:21 PLATON systemd[1]: Starting docker-test.service...
Nov 09 15:20:21 PLATON docker[29205]: Error: No such container: docker-test.service
Nov 09 15:20:21 PLATON systemd[1]: Started docker-test.service.
Nov 09 15:20:22 PLATON docker[29313]: Error response from daemon: No such container: docker-test.service
Nov 09 15:20:22 PLATON systemd[1]: docker-test.service: Control process exited, code=exited, status=1/FAILURE
Nov 09 15:20:22 PLATON docker[29322]: Error: No such container: docker-test.service
Nov 09 15:20:22 PLATON systemd[1]: docker-test.service: Failed with result 'exit-code'.
Nov 09 15:20:22 PLATON systemd[1]: docker-test.service: Service RestartSec=100ms expired, scheduling restart.
Nov 09 15:20:22 PLATON systemd[1]: docker-test.service: Scheduled restart job, restart counter is at 2.
Nov 09 15:20:22 PLATON systemd[1]: Stopped docker-test.service.
```
(truncated, it restarts it 5 times with the same errors)

**To Reproduce**
Steps to reproduce the behavior:
1. Have a docker container that runs and returns 0 (`echo FROM busybox$'\n'CMD '["sh", "-c", "return", "0"]' | docker build -f - .`)
2. Declare it in your configuration.nix (`docker-containers.test.image = "<built container ID here>"`)
3. Run `nixos-rebuild test`
4. Observe `journalctl -u docker-test.service`

**Expected behavior**
It should exit successfully.

**Additional context**
#73111

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.9, NixOS, 19.09.1155.bae4d7daa01 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1155.bae4d7daa01, nixos-unstable-20.03pre200231.7827d3f4497"`
 - channels(atemu): `"nixos-19.09.1155.bae4d7daa01, nixos-unstable-20.03pre200231.7827d3f4497"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  - virtualisation
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73114
