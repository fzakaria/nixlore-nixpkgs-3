From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxd: Unable to launch container
Date: Sat, 28 Mar 2020 16:25:22 +0000
Message-ID: <83607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83607
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After setting ``virtualisation.lxd.enable`` to ``true`` on ``configuration.nix`` I ran ``lxd init`` and selected all default values. I tried to run ``lxc launch images:alpine/3.11 alpine`` and it gave me the following output:

``lxc launch images:alpine/3.11 alpine`` output:
```
Creating alpine
Starting alpine
Error: Failed to run: /nix/store/62xpwfsa3ax2yn5n598g0y2kjx7r55dn-lxd-3.13-bin/bin/.lxd-wrapped forkstart alpine /var/lib/lxd/containers /var/log/lxd/alpine/lxc.conf: 
Try `lxc info --show-log local:alpine` for more info
```
``lxc info --show-log local:alpine`` output:
```
Name: alpine
Location: none
Remote: unix://
Architecture: x86_64
Created: 2020/03/28 16:11 UTC
Status: Stopped
Type: persistent
Profiles: default

Log:

lxc alpine 20200328161130.103 WARN     initutils - initutils.c:setproctitle:341 - Invalid argument - Failed to set cmdline
lxc alpine 20200328161130.288 ERROR    cgfsng - cgroups/cgfsng.c:mkdir_eexist_on_last:1279 - File exists - Failed to create directory "/sys/fs/cgroup/cpuset//lxc.monitor/alpine"
lxc alpine 20200328161130.288 ERROR    cgfsng - cgroups/cgfsng.c:monitor_create_path_for_hierarchy:1300 - Failed to create cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/alpine"
lxc alpine 20200328161130.288 ERROR    cgfsng - cgroups/cgfsng.c:cgfsng_monitor_create:1390 - Failed to create cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/alpine"
lxc alpine 20200328161130.289 ERROR    cgfsng - cgroups/cgfsng.c:mkdir_eexist_on_last:1279 - File exists - Failed to create directory "/sys/fs/cgroup/cpuset//lxc.monitor/alpine-1"
lxc alpine 20200328161130.289 ERROR    cgfsng - cgroups/cgfsng.c:monitor_create_path_for_hierarchy:1300 - Failed to create cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/alpine-1"
lxc alpine 20200328161130.289 ERROR    cgfsng - cgroups/cgfsng.c:cgfsng_monitor_create:1390 - Failed to create cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/alpine-1"
lxc alpine 20200328161130.289 ERROR    cgfsng - cgroups/cgfsng.c:__do_cgroup_enter:1500 - No space left on device - Failed to enter cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/alpine-2/cgroup.procs"
lxc alpine 20200328161130.289 ERROR    start - start.c:__lxc_start:2009 - Failed to enter monitor cgroup
lxc alpine 20200328161130.289 ERROR    lxccontainer - lxccontainer.c:wait_on_daemonized_start:873 - Received container state "STOPPING" instead of "RUNNING"
lxc alpine 20200328161130.290 WARN     cgfsng - cgroups/cgfsng.c:cgfsng_monitor_destroy:1180 - No space left on device - Failed to move monitor 2725 to "/sys/fs/cgroup/cpuset//lxc.pivot/cgroup.procs"

lxc 20200328161130.291 WARN     commands - commands.c:lxc_cmd_rsp_recv:135 - Connection reset by peer - Failed to receive response for command "get_state"
```
**To Reproduce**
Steps to reproduce the behavior:
1. ``lxd init``
2. ``lxc launch images:alpine/3.11 alpine``

**Expected behavior**
Launch the container.

**Additional context**
As noted [here](https://discuss.linuxcontainers.org/t/cannot-launch-containers-with-lxd-3-15-and-lxc-3-2-1/5346/3) by [Filipe Fernandes](https://discuss.linuxcontainers.org/u/ffernand) the following steps will fix the problem:
```
$ lxc start alpine
<error text>

$ echo 0 | sudo tee /sys/fs/cgroup/cpuset//lxc.monitor/cpuset.cpus
$ echo 0 | sudo tee /sys/fs/cgroup/cpuset//lxc.pivot/cpuset.cpus
$ lxc start alpine
<error text>

$ echo 0 | sudo tee /sys/fs/cgroup/cpuset/lxc.payload/cpuset.cpus
$ lxc start alpine
<success>
```
According to him this is necessary because:
- attempt to start the container
- cpuset.cpus updated for lxc.pivot and lxc.monitor
- attempt to start the container again
- cpuset.cpus updated for lxc.payload
- then start the container and succeed

These steps indeed worked on my scenario however I suppose this is not the intended behavior.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.113, NixOS, 19.09.2332.598a9cbed63 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-19.09.2332.598a9cbed63, nixos-unstable-20.09pre218482.3320a06049f"`
 - channels(ratsclub): `"nixos-unstable-20.09pre218482.3320a06049f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83607
