From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grsecurity: Kernel version mismatch
Date: Tue, 05 Aug 2014 22:42:43 +0000
Message-ID: <3427.c51270745@nixpkgs.nixlore.dev>
In-Reply-To: <3427@nixpkgs.nixlore.dev>
References: <3427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3427#issuecomment-51270745
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice I aligned the kernel version and grsecurity version in order to test it a little further. The corresponding `nixpkgs` are [here](https://github.com/aherrmann/nixpkgs/tree/19849879bfe9d0be20a983385e738d442df718e3). A simple test machine is given [here](https://github.com/aherrmann/nixops-grsec-test/tree/9022558ab5306cbe350a6972c9d49e0e629cd6fb).

Unfortunately, it fails to deploy due to an issue with apparmor. Here is the error message after a fresh `create`, and `deploy`:

```
vboxGuest> updating GRUB 2 menu...
vboxGuest> stopping the following units: get-vbox-nixops-client-key.service, local-fs.target, network-interfaces.target, remote-fs.target, systemd-sysctl.service, virtualbox.service
vboxGuest> activating the configuration...
vboxGuest> setting up /etc...
vboxGuest> starting the following units: default.target, encrypted-links.target, get-vbox-nixops-client-key.service, getty.target, ip-up.target, local-fs.target, multi-user.target, network-interfaces.target, network.target, paths.target, remote-fs.target, sockets.target, swap.target, systemd-sysctl.service, timers.target, virtualbox.service
vboxGuest> warning: the following units failed: apparmor.service
vboxGuest>
vboxGuest> ● apparmor.service
vboxGuest>    Loaded: loaded (/nix/store/7jgkyw4hzrwswh4cc0shqrq2nai4ypdb-unit/apparmor.service)
vboxGuest>    Active: failed (Result: exit-code) since Wed 2014-08-06 00:04:20 CEST; 85ms ago
vboxGuest>   Process: 2348 ExecStart=/nix/store/ykbrwy2c5wyf5a2yq0ys1m3dcl03rkn6-apparmor-2.8.3/sbin/apparmor_parser -rKv -I /nix/store/ykbrwy2c5wyf5a2yq0ys1m3dcl03rkn6-apparmor-2.8.3/etc/apparmor.d/ /nix/store/j1khg8q58yn0hlw4yw89chqrww1qxcpd-ping (code=exited, status=1/FAILURE)
vboxGuest>  Main PID: 2348 (code=exited, status=1/FAILURE)
vboxGuest>
vboxGuest> Aug 06 00:04:20 vboxGuest apparmor_parser[2348]: Warning: unable to find a suitable fs in /proc/mounts, is it mounted?
vboxGuest> Aug 06 00:04:20 vboxGuest apparmor_parser[2348]: Use --subdomainfs to override.
vboxGuest> Aug 06 00:04:20 vboxGuest systemd[1]: apparmor.service: main process exited, code=exited, status=1/FAILURE
vboxGuest> Aug 06 00:04:20 vboxGuest systemd[1]: Failed to start apparmor.service.
vboxGuest> Aug 06 00:04:20 vboxGuest systemd[1]: Unit apparmor.service entered failed state.
vboxGuest> error: unable to activate new configuration
error: activation of 1 of 1 machines failed (namely on ‘vboxGuest’)
```

`journalctl` says:

```
Aug 06 00:04:20 vboxGuest systemd[1]: Starting Apply Kernel Variables...
Aug 06 00:04:20 vboxGuest apparmor_parser[2327]: Warning: unable to find a suitable fs in /proc/mounts, is it mounted?
Aug 06 00:04:20 vboxGuest apparmor_parser[2327]: Use --subdomainfs to override.
Aug 06 00:04:20 vboxGuest VBoxService[2324]: VBoxService 4.3.12 r93733 (verbosity: 0) linux.amd64 (May 16 2014 14:14:24) release log
Aug 06 00:04:20 vboxGuest VBoxService[2324]: 00:00:00.000398 main     Log opened 2014-08-05T22:04:20.259230000Z
Aug 06 00:04:20 vboxGuest VBoxService[2324]: 00:00:00.001217 main     OS Product: Linux
Aug 06 00:04:20 vboxGuest VBoxService[2324]: 00:00:00.001755 main     OS Release: 3.4.67
Aug 06 00:04:20 vboxGuest VBoxService[2324]: 00:00:00.002056 main     OS Version: #1-NixOS SMP Thu Oct 24 13:12:48 UTC 2013
Aug 06 00:04:20 vboxGuest VBoxService[2324]: 00:00:00.002332 main     OS Service Pack: #1-NixOS SMP Thu Oct 24 13:12:48 UTC 2013
Aug 06 00:04:20 vboxGuest VBoxService[2324]: 00:00:00.002637 main     Executable: /nix/store/0x7gp1yi0pipmhd2qkwcm0qhr5l87bra-VirtualBox-GuestAdditio
Aug 06 00:04:20 vboxGuest VBoxService[2324]: 00:00:00.002638 main     Process ID: 2324
Aug 06 00:04:20 vboxGuest VBoxService[2324]: 00:00:00.002639 main     Package type: LINUX_64BITS_GENERIC
Aug 06 00:04:20 vboxGuest VBoxService[2324]: 00:00:00.008499 main     4.3.12 r93733 started. Verbose level = 0
Aug 06 00:04:20 vboxGuest systemd[1]: Started SCSI Link Power Management Policy.
Aug 06 00:04:20 vboxGuest systemd[1]: apparmor.service: main process exited, code=exited, status=1/FAILURE
Aug 06 00:04:20 vboxGuest systemd[1]: Failed to start apparmor.service.
Aug 06 00:04:20 vboxGuest systemd[1]: Unit apparmor.service entered failed state.
Aug 06 00:04:20 vboxGuest systemd[1]: Started Apply Kernel Variables.
```

`/proc/mounts` contains the following:

```
rootfs / rootfs rw 0 0
none /proc proc rw,relatime 0 0
none /sys sysfs rw,relatime 0 0
none /dev devtmpfs rw,relatime,size=51232k,nr_inodes=127240,mode=755 0 0
none /run tmpfs rw,relatime,size=256148k,mode=755 0 0
/dev/disk/by-label/nixos / ext4 rw,relatime,data=ordered 0 0
/dev/disk/by-label/nixos /nix/store ext4 ro,relatime,data=ordered 0 0
tmpfs /dev/shm tmpfs rw,relatime 0 0
securityfs /sys/kernel/security securityfs rw,nosuid,nodev,noexec,relatime 0 0
devpts /dev/pts devpts rw,nosuid,noexec,relatime,gid=3,mode=620,ptmxmode=000 0 0
tmpfs /sys/fs/cgroup tmpfs ro,nosuid,nodev,noexec,mode=755 0 0
cgroup /sys/fs/cgroup/systemd cgroup rw,nosuid,nodev,noexec,relatime,release_agent=/run/current-system/systemd/lib/systemd/systemd-cgroups-agent,name=systemd 0 0
cgroup /sys/fs/cgroup/cpuset cgroup rw,nosuid,nodev,noexec,relatime,cpuset 0 0
cgroup /sys/fs/cgroup/cpu,cpuacct cgroup rw,nosuid,nodev,noexec,relatime,cpuacct,cpu 0 0
cgroup /sys/fs/cgroup/memory cgroup rw,nosuid,nodev,noexec,relatime,memory 0 0
cgroup /sys/fs/cgroup/devices cgroup rw,nosuid,nodev,noexec,relatime,devices 0 0
cgroup /sys/fs/cgroup/freezer cgroup rw,nosuid,nodev,noexec,relatime,freezer 0 0
cgroup /sys/fs/cgroup/blkio cgroup rw,nosuid,nodev,noexec,relatime,blkio 0 0
debugfs /sys/kernel/debug debugfs rw,relatime 0 0
hugetlbfs /dev/hugepages hugetlbfs rw,relatime 0 0
mqueue /dev/mqueue mqueue rw,relatime 0 0
tmpfs /run/user/0 tmpfs rw,nosuid,nodev,relatime,size=102460k,mode=700 0 0
```

During an attempted reboot the kernel panics at start-up, giving the following message:
![kernel_panick](http://i.imgur.com/A2xo0nF.png)

After a cold start the system boots and further deploy operations work. Though, this is a bit shaky.

If I comment out all the grsecurity stuff, then the machine is configured without any errors. Am I doing something wrong, or is it one of those places where grsecurity is not ready for production yet?
