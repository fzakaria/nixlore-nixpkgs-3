From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rabbitmq is broken on release-18.03
Date: Thu, 22 Mar 2018 17:36:28 +0000
Message-ID: <37638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37638
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`rabbitmq_server` fails to build on release-18.03 (a614f9f4c1b) but it builds on master.
```
nix-build ./ -A rabbitmq_server 
these derivations will be built:
  /nix/store/ijvnmcf4zhc7jkv16k045s0pyrd0c1z2-rabbitmq-server-3.6.15.drv
building '/nix/store/ijvnmcf4zhc7jkv16k045s0pyrd0c1z2-rabbitmq-server-3.6.15.drv'...
...
...
...
build flags: SHELL=/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash
init terminating in do_boot ()

Crash dump is being written to: erl_crash.dump...done
make[1]: Entering directory '/tmp/nix-build-rabbitmq-server-3.6.15.drv-1/rabbitmq-server-3.6.15/deps/rabbit_common'
make[2]: Entering directory '/tmp/nix-build-rabbitmq-server-3.6.15.drv-1/rabbitmq-server-3.6.15/deps/recon'
 DEPEND recon.d
{"init terminating in do_boot",{'cannot get bootfile','start_clean.boot'}}
init terminating in do_boot ()

Crash dump is being written to: erl_crash.dump...done
make[2]: *** [/tmp/nix-build-rabbitmq-server-3.6.15.drv-1/rabbitmq-server-3.6.15/deps/rabbit_common/erlang.mk:5092: recon.d] Error 1
...
...
```

### Steps to reproduce
```
cd nixpkgs/
git checkout a614f9f4c1ba72a9f0dedb3332aeec480c3c46c8
nix-build ./ -A rabbitmq_server
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
- system: `"x86_64-linux"`
 - host os: `Linux 4.9.80, NixOS, 17.09.3008.c831224528c (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.12pre5873_b76e282d`
 - channels(lewo): `"contrail, contrail-testing"`
 - channels(root): `"nixos-17.09.3008.c831224528c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37638
