From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Every LXD container fails to start
Date: Sat, 28 Sep 2019 10:34:16 +0000
Message-ID: <69818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69818
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm not able to start any (freshly created) container in lxd.

**To Reproduce**
Steps to reproduce the behavior:
1. `virtualisation.lxd.enable = true`
2. `sudo lxd --init`
3. `lxc launch images:alpine/3.10`

**Expected behavior**
Container starts without issues.

**Additional context**
Log gathered via `lxc info --show-log enabled-sponge`
```
lxc enabled-sponge 20190928102355.329 WARN     initutils - initutils.c:setproctitle:341 - Invalid argument - Failed to set cmdline
lxc enabled-sponge 20190928102355.370 ERROR    cgfsng - cgroups/cgfsng.c:mkdir_eexist_on_last:1279 - File exists - Failed to create directory "/sys/fs/cgroup/cpuset//lxc.monitor/enabled-sponge"
lxc enabled-sponge 20190928102355.370 ERROR    cgfsng - cgroups/cgfsng.c:monitor_create_path_for_hierarchy:1300 - Failed to create cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/enabled-sponge"
lxc enabled-sponge 20190928102355.370 ERROR    cgfsng - cgroups/cgfsng.c:cgfsng_monitor_create:1390 - Failed to create cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/enabled-sponge"
lxc enabled-sponge 20190928102355.370 ERROR    cgfsng - cgroups/cgfsng.c:mkdir_eexist_on_last:1279 - File exists - Failed to create directory "/sys/fs/cgroup/cpuset//lxc.monitor/enabled-sponge-1"
lxc enabled-sponge 20190928102355.370 ERROR    cgfsng - cgroups/cgfsng.c:monitor_create_path_for_hierarchy:1300 - Failed to create cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/enabled-sponge-1"
lxc enabled-sponge 20190928102355.370 ERROR    cgfsng - cgroups/cgfsng.c:cgfsng_monitor_create:1390 - Failed to create cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/enabled-sponge-1"
lxc enabled-sponge 20190928102355.371 ERROR    cgfsng - cgroups/cgfsng.c:mkdir_eexist_on_last:1279 - File exists - Failed to create directory "/sys/fs/cgroup/cpuset//lxc.monitor/enabled-sponge-2"
lxc enabled-sponge 20190928102355.371 ERROR    cgfsng - cgroups/cgfsng.c:monitor_create_path_for_hierarchy:1300 - Failed to create cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/enabled-sponge-2"
lxc enabled-sponge 20190928102355.371 ERROR    cgfsng - cgroups/cgfsng.c:cgfsng_monitor_create:1390 - Failed to create cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/enabled-sponge-2"
lxc enabled-sponge 20190928102355.372 ERROR    cgfsng - cgroups/cgfsng.c:__do_cgroup_enter:1500 - No space left on device - Failed to enter cgroup "/sys/fs/cgroup/cpuset//lxc.monitor/enabled-sponge-3/cgroup.procs"
lxc enabled-sponge 20190928102355.372 ERROR    start - start.c:__lxc_start:2009 - Failed to enter monitor cgroup
lxc enabled-sponge 20190928102355.372 ERROR    lxccontainer - lxccontainer.c:wait_on_daemonized_start:873 - Received container state "STOPPING" instead of "RUNNING"
lxc enabled-sponge 20190928102355.374 WARN     cgfsng - cgroups/cgfsng.c:cgfsng_monitor_destroy:1180 - No space left on device - Failed to move monitor 20481 to "/sys/fs/cgroup/cpuset//lxc.pivot/cgroup.procs"

lxc 20190928102355.374 WARN     commands - commands.c:lxc_cmd_rsp_recv:135 - Connection reset by peer - Failed to receive response for command "get_state"
```
Regarding the not enough space, I'm quiet sure that the report is wrong:
```
$ df -x tmpfs -x devtmpfs -h
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda2       466G  367G   97G  80% /
/dev/sda2       466G  367G   97G  80% /nix
/dev/sda2       466G  367G   97G  80% /var
/dev/sda1       500M   31M  470M   7% /boot
/dev/sda2       466G  367G   97G  80% /home
```

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0, NixOS, 19.09beta439.b30f86ffc6a (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09beta439.b30f86ffc6a"`
 - channels(wucke13): `"nixos-unstable-19.09pre192418.e19054ab3cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
  lxd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69818
