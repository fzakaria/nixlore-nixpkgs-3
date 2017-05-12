From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot create unprivileged LXC containers - Required cgroups aren't set up
Date: Fri, 12 May 2017 23:43:08 +0000
Message-ID: <25754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25754
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to create unprivileged LXC containers, It sure seems like it's a lot harder than it should be.

I don't know if out of the box i'm supposed to be able to make unprivileged LXC containers on NixOS, it sure seems like most of the requirements are there - user namespaces in the kernel, and sub{g,u}id mapping, but when I try to start my container I get missing cgroups errors. 

### Steps to reproduce

I have done the following to set up unprivileged containers:

```
virtualisation = {
  lxc = {
    enable = true;
    defaultConfig = ''
      lxc.include = ${pkgs.lxcfs}/share/lxc/config/common.conf.d/00-lxcfs.conf
    '';
    systemConfig = ''
      lxc.rootfs.backend = zfs
      lxc.lxcpath = /var/lib/lxc
      lxc.bdev.zfs.root = vault/sys/atom/var/lib/lxc
    '';
    lxcfs.enable = true;
  };
};
```

Setup subuid and subgid mappings:

```
users.users.john = {
      # ...
      subUidRanges = [
        { startUid = 100000; count = 65536; }
      ];
      subGidRanges = [
        { startGid = 100000; count = 65536; }
      ];
};
```

### Problem

At this point if you try to create an unprivileged container you will be met with the error message shown below due to missing the required cgroups.

```
cat ~/.local/share/lxc/precise/precise.log
      lxc-start 20170512221216.548 ERROR    lxc_cgfs - cgroups/cgfs.c:lxc_cgroupfs_create:1022 - Permission denied - Could not create cgroup '/lxc' in '/sys/fs/cgroup/freezer'.
      lxc-start 20170512221216.548 ERROR    lxc_cgfs - cgroups/cgfs.c:cgroup_rmdir:209 - Permission denied - cgroup_rmdir: failed to delete /sys/fs/cgroup/freezer/
      lxc-start 20170512221216.548 ERROR    lxc_cgfs - cgroups/cgfs.c:cgroup_rmdir:209 - Permission denied - cgroup_rmdir: failed to delete /sys/fs/cgroup/cpuset/
      lxc-start 20170512221216.548 ERROR    lxc_cgfs - cgroups/cgfs.c:cgroup_rmdir:209 - Permission denied - cgroup_rmdir: failed to delete /sys/fs/cgroup/cpu,cpuacct/
      lxc-start 20170512221216.549 ERROR    lxc_cgfs - cgroups/cgfs.c:cgroup_rmdir:209 - Permission denied - cgroup_rmdir: failed to delete /sys/fs/cgroup/net_cls/
      lxc-start 20170512221216.549 ERROR    lxc_cgfs - cgroups/cgfs.c:cgroup_rmdir:209 - Permission denied - cgroup_rmdir: failed to delete /sys/fs/cgroup/memory/
      lxc-start 20170512221216.549 ERROR    lxc_cgfs - cgroups/cgfs.c:cgroup_rmdir:209 - Permission denied - cgroup_rmdir: failed to delete /sys/fs/cgroup/blkio/
      lxc-start 20170512221216.549 ERROR    lxc_cgfs - cgroups/cgfs.c:cgroup_rmdir:209 - Permission denied - cgroup_rmdir: failed to delete /sys/fs/cgroup/pids/user.slice/user-1000.slice/session-1.scope
      lxc-start 20170512221216.549 ERROR    lxc_cgfs - cgroups/cgfs.c:cgroup_rmdir:209 - Permission denied - cgroup_rmdir: failed to delete /sys/fs/cgroup/devices/user.slice
      lxc-start 20170512221216.549 ERROR    lxc_cgfs - cgroups/cgfs.c:cgroup_rmdir:209 - Permission denied - cgroup_rmdir: failed to delete /sys/fs/cgroup/systemd/user.slice/user-1000.slice/session-1.scope
      lxc-start 20170512221216.549 ERROR    lxc_start - start.c:lxc_spawn:1108 - Failed creating cgroups.
      lxc-start 20170512221216.549 ERROR    lxc_start - start.c:__lxc_start:1346 - Failed to spawn container "precise".
      lxc-start 20170512221221.554 ERROR    lxc_start_ui - tools/lxc_start.c:main:366 - The container failed to start.
      lxc-start 20170512221221.554 ERROR    lxc_start_ui - tools/lxc_start.c:main:368 - To get more details, run the container in foreground mode.
      lxc-start 20170512221221.554 ERROR    lxc_start_ui - tools/lxc_start.c:main:370 - Additional information can be obtained by setting the --logfile and --logpriority options.
```

Even with lxcfs I don't have the proper cgroups set up for my user: 

```
cat /proc/self/cgroup
9:freezer:/
8:cpuset:/
7:cpu,cpuacct:/
6:net_cls:/
5:memory:/
4:blkio:/
3:pids:/user.slice/user-1000.slice/session-1.scope
2:devices:/user.slice
1:name=systemd:/user.slice/user-1000.slice/session-1.scope
```

### Create Required cgroups

The suggested solution I have found describes using [cgm](https://linuxcontainers.org/cgmanager/manpages/man1/cgm.1.html) to set the proper cgroups, 

```
sudo cgm create all $USER
sudo cgm chown all $USER $(id -u $USER) $(id -g $USER)
cgm movepid all $USER $PPID
```

and while [cgmanager](https://linuxcontainers.org/cgmanager/introduction/) is [on NixOS](https://nixos.org/nixos/options.html#cgmanager), I can't find anything about cgm.

The only alternative I found it works is running [a script](https://unix.stackexchange.com/questions/170998/how-to-create-user-cgroups-with-systemd) to create the cgroups in the current shell:

```
for d in /sys/fs/cgroup/*; do
        f=$(basename $d)
        echo "looking at $f"
        if [ "$f" = "cpuset" ]; then
                echo 1 | sudo tee -a $d/cgroup.clone_children;
        elif [ "$f" = "memory" ]; then
                echo 1 | sudo tee -a $d/memory.use_hierarchy;
        fi
        sudo mkdir -p $d/$USER
        sudo chown -R $USER $d/$USER
        echo $$ > $d/$USER/tasks
done
```

Now the proper cgroups are setup:

```
cat /proc/self/cgroup
9:memory:/john
8:devices:/john
7:net_cls:/john
6:cpuset:/john
5:freezer:/john
4:pids:/john
3:cpu,cpuacct:/john
2:blkio:/john
1:name=systemd:/john
```

### Allow Incomplete AppArmor

Then I get this error:

```
      lxc-start 20170513000106.203 ERROR    lxc_apparmor - lsm/apparmor.c:apparmor_process_label_set:220 - If you really want to start this container, set
      lxc-start 20170513000106.203 ERROR    lxc_apparmor - lsm/apparmor.c:apparmor_process_label_set:221 - lxc.aa_allow_incomplete = 1
      lxc-start 20170513000106.203 ERROR    lxc_apparmor - lsm/apparmor.c:apparmor_process_label_set:222 - in your container configuration file
```

The solution is [disabling apparmor](https://serverfault.com/questions/646176/lxc-container-not-starting).

```
lxc.aa_allow_incomplete = 1
```

I'm now able to run the unprivileged container.

## Technical details

* System: (NixOS: 17.03.1091.dc7dc77cde (Gorilla))
* Nix version: (nix-env (Nix) 1.11.8)
* Nixpkgs version: ("17.03.1091.dc7dc77cde")
* Sandboxing enabled: (build-use-sandbox = true)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25754
