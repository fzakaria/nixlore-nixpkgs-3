From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add support for global LXC config files
Date: Sat, 07 Mar 2015 22:49:34 +0000
Message-ID: <4573.c77714923@nixpkgs.nixlore.dev>
In-Reply-To: <4573@nixpkgs.nixlore.dev>
References: <4573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4573#issuecomment-77714923
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone successfully running LXC on NixOS?

I followed the instructions on https://linuxcontainers.org/lxc/getting-started/ (and adding users.extraUsers.*.subUidRanges and subGidRanges), but then there are some issues:

```
$ lxc-start -n my-container
lxc_container: Could not set clone_children to 1 for cpuset hierarchy in parent cgroup.
lxc_container: Read-only file system - cgroup_rmdir: failed to delete /sys/fs/cgroup/blkio/
lxc_container: Read-only file system - cgroup_rmdir: failed to delete /sys/fs/cgroup/net_cls/
lxc_container: Read-only file system - cgroup_rmdir: failed to delete /sys/fs/cgroup/freezer/
lxc_container: Read-only file system - cgroup_rmdir: failed to delete /sys/fs/cgroup/devices/
lxc_container: Read-only file system - cgroup_rmdir: failed to delete /sys/fs/cgroup/memory/
lxc_container: Read-only file system - cgroup_rmdir: failed to delete /sys/fs/cgroup/cpu,cpuacct/
lxc_container: Read-only file system - cgroup_rmdir: failed to delete /sys/fs/cgroup/cpuset/
lxc_container: failed creating cgroups
lxc_container: failed to spawn 'my-container'
lxc_container: The container failed to start.
lxc_container: Additional information can be obtained by setting the --logfile and --logpriority options.
```

According to https://github.com/lxc/lxc/issues/369#issuecomment-64991362, the issue is that the cgroup mounts lack the 'clone_children' flag, set to 1. I see that NixOS lacks that flag:

```
$ mount | grep cgroup
...
cgroup on /sys/fs/cgroup/cpuset type cgroup (rw,nosuid,nodev,noexec,relatime,cpuset)
```

Ok, manually working around that:

```
echo 1 | sudo tee /sys/fs/cgroup/cpuset/cgroup.clone_children
```

Trying again with "lxc-start" fails with insufficient write permissions on various
sub-directories under /sys/fs/cgroup/. Fixing manually with chmod a+w (hack).

When all permissions are sorted out:

```
$ lxc-start -n my-container
Failed to open /nix/store/9dc0igigigvjlk0w7yv2gp75mi8mdi4f-lxc-1.0.6/etc/lxc/lxc-usernet: No such file or directory
Quota reached
lxc_container: failed to create the configured network
```

That lxc store path exists, but not the .../etc/lxc/lxc-usernet path. I guess LXC
should have read /etc/lxc/lxc-usernet instead (which I have configured with proper content).

@fpletz: Did LXC work for you at the time you submitted this PR?
