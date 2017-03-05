From: "alexozer" <alexozer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Sun, 05 Mar 2017 01:14:55 +0000
Message-ID: <9735.c284197313@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-284197313
X-GitHub-Login: alexozer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried following your instructions @alexander255 on Arch Linux but I get this when booting the container with `lxc-start` with the `--logfile` option:

```
      lxc-start 20170305011300.554 ERROR    lxc_cgfsng - cgroups/cgfsng.c:create_path_for_hierarchy:1306 - Path "/sys/fs/cgroup/systemd//lxc/cuauv" already existed.
      lxc-start 20170305011300.554 ERROR    lxc_cgfsng - cgroups/cgfsng.c:cgfsng_create:1363 - No such file or directory - Failed to create /sys/fs/cgroup/systemd//lxc/cuauv: No such file or directory
      lxc-start 20170305011300.559 ERROR    lxc_conf - conf.c:setup_mount:2001 - No such file or directory - failed to use '/var/lib/lxc/cuauv/fstab'
      lxc-start 20170305011300.559 ERROR    lxc_conf - conf.c:lxc_setup:3864 - failed to setup the mounts for 'cuauv'
      lxc-start 20170305011300.559 ERROR    lxc_start - start.c:do_start:811 - Failed to setup container "cuauv".
      lxc-start 20170305011300.559 ERROR    lxc_sync - sync.c:__sync_wait:57 - An error occurred in another process (expected sequence number 3)
      lxc-start 20170305011300.559 ERROR    lxc_start - start.c:__lxc_start:1346 - Failed to spawn container "cuauv".
      lxc-start 20170305011300.598 ERROR    lxc_start_ui - tools/lxc_start.c:main:366 - The container failed to start.
      lxc-start 20170305011300.598 ERROR    lxc_start_ui - tools/lxc_start.c:main:370 - Additional information can be obtained by setting the --logfile and --logpriority options.
```
