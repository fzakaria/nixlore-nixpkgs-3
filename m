From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc launch fails: Too many open files (regression from 19.09)
Date: Fri, 27 Dec 2019 02:53:07 +0000
Message-ID: <75467.c569172776@nixpkgs.nixlore.dev>
In-Reply-To: <75467@nixpkgs.nixlore.dev>
References: <75467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75467#issuecomment-569172776
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still doesn’t work with #71978 and `virtualisation.lxd.recommendedSysctlSettings = true`.

```console
$ lxc launch ubuntu:18.04
Creating the container
Container name is: right-macaque
Starting right-macaque
Error: Failed to run: /nix/store/cknsj5caig0wkr8imm8vhg3rgd0fha9a-lxd-3.18-bin/bin/.lxd-wrapped forkstart right-macaque /var/lib/lxd/containers /var/log/lxd/right-macaque/lxc.conf:
Try `lxc info --show-log local:right-macaque` for more info

$ lxc info --show-log local:right-macaque
Name: right-macaque
Location: none
Remote: unix://
Architecture: x86_64
Created: 2019/12/27 02:30 UTC
Status: Stopped
Type: persistent
Profiles: default

Log:

lxc right-macaque 20191227023032.125 WARN     initutils - initutils.c:setproctitle:341 - Invalid argument - Failed to set cmdline
lxc right-macaque 20191227023032.392 ERROR    cgfsng - cgroups/cgfsng.c:__do_cgroup_enter:1500 - No space left on device - Failed to enter cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/right-macaque/cgroup.procs"
lxc right-macaque 20191227023032.392 ERROR    start - start.c:__lxc_start:2009 - Failed to enter monitor cgroup
lxc right-macaque 20191227023032.393 ERROR    lxccontainer - lxccontainer.c:wait_on_daemonized_start:873 - Received container state "STOPPING" instead of "RUNNING"
lxc right-macaque 20191227023032.510 WARN     cgfsng - cgroups/cgfsng.c:cgfsng_monitor_destroy:1180 - No space left on device - Failed to move monitor 2129 to "/sys/fs/cgroup/cpuset//lxc.pivot/cgroup.procs"

lxc 20191227023032.511 WARN     commands - commands.c:lxc_cmd_rsp_recv:135 - Connection reset by peer - Failed to receive response for command "get_state"
```
