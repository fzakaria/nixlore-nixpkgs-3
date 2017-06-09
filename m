From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc fails to start
Date: Fri, 09 Jun 2017 21:24:20 +0000
Message-ID: <26494.c307503458@nixpkgs.nixlore.dev>
In-Reply-To: <26494@nixpkgs.nixlore.dev>
References: <26494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26494#issuecomment-307503458
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lxcfs over fuse, interesting.

$ nix-env -iA nixos.cgmanager
installing ‘cgmanager-0.41’
building path(s) ‘/nix/store/9a36hff2syrhma84yagby4gvjmq2g057-user-environment’
created 2445 symlinks in user environment
$ nix-env -iA nixos.lxcfs
installing ‘lxcfs-unstable-2017-03-02’
building path(s) ‘/nix/store/sqk8bidmpb2jv4w80rhx7wi4pddxava3-user-environment’
created 2454 symlinks in user environment

\# systemctl |grep cgm
cgmanager.service                                                                                          loaded active running   Cgroup management daemon                                                  
$ sudo cgm create all me
$ sudo cgm chown all me $(id -u) $(id -g)
$ sudo cgm movepid all me $$
$ lxc-start -n t1 -F
lxc-start: lsm/apparmor.c: apparmor_process_label_set: 220 If you really want to start this container, set
                                                                                                          lxc-start: lsm/apparmor.c: apparmor_process_label_set: 221 lxc.aa_allow_incomplete = 1
lxc-start: lsm/apparmor.c: apparmor_process_label_set: 222 in your container configuration file
                                                                                               lxc-start: sync.c: __sync_wait: 57 An error occurred in another process (expected sequence number 5)
   lxc-start: start.c: __lxc_start: 1346 Failed to spawn container "t1".
                                                                        lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 534 call to cgmanager_remove_sync failed: invalid request
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 536 Error removing blkio:lxc/t1
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 534 call to cgmanager_remove_sync failed: invalid request
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 536 Error removing cpu,cpuacct:lxc/t1
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 534 call to cgmanager_remove_sync failed: invalid request
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 536 Error removing cpuset:lxc/t1
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 534 call to cgmanager_remove_sync failed: invalid request
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 536 Error removing devices:lxc/t1
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 534 call to cgmanager_remove_sync failed: invalid request
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 536 Error removing freezer:lxc/t1
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 534 call to cgmanager_remove_sync failed: invalid request
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 536 Error removing memory:lxc/t1
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 534 call to cgmanager_remove_sync failed: invalid request
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 536 Error removing net_cls:lxc/t1
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 534 call to cgmanager_remove_sync failed: invalid request
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 536 Error removing pids:lxc/t1
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 534 call to cgmanager_remove_sync failed: invalid request
lxc-start: cgroups/cgmanager.c: cgm_remove_cgroup: 536 Error removing name=systemd:lxc/t1
lxc-start: tools/lxc_start.c: main: 366 The container failed to start.
lxc-start: tools/lxc_start.c: main: 370 Additional information can be obtained by setting the --logfile and --logpriority options.

I must be doing terribly wrong to get 'invalid request' :( I'll try again tmrrw, thnx.
