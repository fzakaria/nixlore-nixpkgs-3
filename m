From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tests/riak.nix fails on master, 17.09 & 17.03
Date: Fri, 08 Dec 2017 15:45:05 +0000
Message-ID: <32453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32453
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

During preperations for a PR (#32454) that touches riak and erlang I was trying to ensure that my changes aren't breaking riak. 

I started executing the `nixos/tests/riak.nix` tests on unstable (master & latest channel), 17.09 and 17.03 which all failed to execute.

Before doing further investigations I decided to post this here. Maybe one of the riak maintainers/contributors (@cstrahan @mdaiter) has a clue why they are failing.

The output from the tests is almost the same between all versions. They all complain about the config format being invalid. 

17.03 log:
```
master# 15:11:20.799 [error] Error parsing /etc/riak/advanced.config, incorrect format: []
[…]
master# Error generating config with cuttlefish
master#   run `riak config generate -l debug` for more information.
^E^Emaster: exit status 0
master: must succeed: riak ping 2>&1
master: exit status 1
master: output: Node 'riak@127.0.0.1' not responding to pings.
error: command `riak ping 2>&1' did not succeed (exit code 1)
command `riak ping 2>&1' did not succeed (exit code 1)
cleaning up
killing master (pid 29551)
vde_switch: EOF on stdin, cleaning up and exiting
vde_switch: Could not remove ctl dir '/tmp/nix-build-vm-test-run-riak.drv-0/vde1.ctl': Directory not empty
builder for ‘/nix/store/17czxqasss6haz9zzvzwppww2a7ajads-vm-test-run-riak.drv’ failed with exit code 255
error: build of ‘/nix/store/17czxqasss6haz9zzvzwppww2a7ajads-vm-test-run-riak.drv’ failed
```

17.09 log:
```
master# 15:24:07.181 [error] Error parsing /etc/riak/advanced.config, incorrect format: []
master# Error generating config with cuttlefish
master#   run `riak config generate -l debug` for more information.
```

same for master…

### Steps to reproduce

```sh
for branch in channels/nixos-unstable channels/nixos-17.09 channels/nixos-17.03; do
  git checkout $branch
  nix-build -I nixpkgs=. nixos/tests/riak.nx
done
```


## Technical details


Probably unrelated but the host used to run `nix-build` (for the tests) provides the following details:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 18.03pre121925.3eccd0b11d1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre121925.3eccd0b11d1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32453
