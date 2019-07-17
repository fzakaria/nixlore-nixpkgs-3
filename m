From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't start 100 nixos-containers
Date: Wed, 17 Jul 2019 20:37:33 +0000
Message-ID: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to start 100 identical containers on NixOS.

I have already raised the inotify max_user_instances limit like suggested in https://github.com/NixOS/nixpkgs/issues/36214.
```
  boot.kernel.sysctl = {
    # Fix "Failed to allocate directory watch: Too many open files"
    # or "Insufficent watch descriptors available."
    "fs.inotify.max_user_instances" = 8192;
  };
```
That helped to get 40 containers running, but 100 explode shortly after start.

Here are the log lines from a single container:
```
[davidak@ethmoid:~]$ grep target18 journal.log 
Jul 17 13:37:29 targets-host systemd[1]: Starting Container 'target18'...
Jul 17 13:37:36 targets-host container target18[1906]: Spawning container target18 on /var/lib/containers/target18.
Jul 17 13:37:36 targets-host container target18[1906]: Press ^] three times within 1s to kill container.
Jul 17 13:37:37 targets-host kernel: IPv6: ADDRCONF(NETDEV_UP): vb-target18: link is not ready
Jul 17 13:37:37 targets-host kernel: br0: port 2(vb-target18) entered blocking state
Jul 17 13:37:37 targets-host kernel: br0: port 2(vb-target18) entered disabled state
Jul 17 13:37:37 targets-host kernel: device vb-target18 entered promiscuous mode
Jul 17 13:37:37 targets-host systemd-machined[1901]: New machine target18.
Jul 17 13:37:40 targets-host kernel: IPv6: ADDRCONF(NETDEV_CHANGE): vb-target18: link becomes ready
Jul 17 13:37:40 targets-host kernel: br0: port 2(vb-target18) entered blocking state
Jul 17 13:37:40 targets-host kernel: br0: port 2(vb-target18) entered forwarding state
Jul 17 13:37:41 targets-host container target18[1906]: <<< NixOS Stage 2 >>>
Jul 17 13:37:47 targets-host container target18[1906]: tee: /proc/self/fd/10: No such device or address
Jul 17 13:38:44 targets-host container target18[1906]: starting systemd...
Jul 17 13:38:44 targets-host container target18[1906]: systemd 239 running in system mode. (+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=hybrid)
Jul 17 13:38:44 targets-host container target18[1906]: Detected virtualization systemd-nspawn.
Jul 17 13:38:44 targets-host container target18[1906]: Detected architecture x86-64.
Jul 17 13:38:44 targets-host container target18[1906]: [1B blob data]
Jul 17 13:38:44 targets-host container target18[1906]: Welcome to NixOS 19.03.172979.8634c3b6199 (Koi)!
Jul 17 13:38:44 targets-host container target18[1906]: [1B blob data]
Jul 17 13:38:44 targets-host container target18[1906]: Set hostname to <target18>.
Jul 17 13:38:44 targets-host container target18[1906]: Initializing machine ID from container UUID.
Jul 17 13:38:44 targets-host container target18[1906]: Failed to install release agent, ignoring: No such file or directory
Jul 17 13:38:45 targets-host container target18[1906]: File /nix/store/64w1hwm93r0bnbrq6dwprnqlc5dwaplj-systemd-239.20190219/example/systemd/system/systemd-journald.service:36 configures an IP firewall (IPAddressDeny=any), but the local system does not support BPF/cgroup based firewalling.
Jul 17 13:38:45 targets-host container target18[1906]: Proceeding WITHOUT firewalling in effect! (This warning is only shown for the first loaded unit using IP firewalling.)
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Listening on Journal Socket.
Jul 17 13:38:46 targets-host container target18[1906]:          Mounting POSIX Message Queue File System...
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Reached target Swap.
Jul 17 13:38:46 targets-host container target18[1906]:          Starting Update UTMP about System Boot/Shutdown...
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Started Dispatch Password Requests to Console Directory Watch.
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Reached target All Network Interfaces (deprecated).
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Reached target Remote File Systems.
Jul 17 13:38:46 targets-host container target18[1906]:          Mounting Huge Pages File System...
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Created slice User and Session Slice.
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Reached target Slices.
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Listening on Journal Socket (/dev/log).
Jul 17 13:38:46 targets-host container target18[1906]:          Starting Journal Service...
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Started Forward Password Requests to Wall Directory Watch.
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Reached target Paths.
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Reached target Local File Systems (Pre).
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Reached target Local File Systems.
Jul 17 13:38:46 targets-host container target18[1906]:          Starting Rebuild Journal Catalog...
Jul 17 13:38:46 targets-host container target18[1906]:          Starting Apply Kernel Variables...
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Created slice system-getty.slice.
Jul 17 13:38:46 targets-host container target18[1906]: [  OK  ] Listening on initctl Compatibility Named Pipe.
Jul 17 13:38:47 targets-host container target18[1906]: [  OK  ] Mounted POSIX Message Queue File System.
Jul 17 13:38:47 targets-host container target18[1906]: [  OK  ] Mounted Huge Pages File System.
Jul 17 13:38:47 targets-host container target18[1906]: [  OK  ] Started Apply Kernel Variables.
Jul 17 13:38:47 targets-host container target18[1906]:          Starting Networking Setup...
Jul 17 13:38:47 targets-host container target18[1906]: [  OK  ] Started Update UTMP about System Boot/Shutdown.
Jul 17 13:38:47 targets-host container target18[1906]: [  OK  ] Started Rebuild Journal Catalog.
Jul 17 13:38:47 targets-host container target18[1906]:          Starting Update is Completed...
Jul 17 13:38:48 targets-host container target18[1906]: [  OK  ] Started Journal Service.
Jul 17 13:38:48 targets-host container target18[1906]:          Starting Flush Journal to Persistent Storage...
Jul 17 13:38:48 targets-host container target18[1906]: [  OK  ] Started Update is Completed.
Jul 17 13:38:48 targets-host container target18[1906]: [  OK  ] Reached target System Initialization.
Jul 17 13:38:48 targets-host container target18[1906]: [  OK  ] Listening on SSH Socket.
Jul 17 13:38:48 targets-host container target18[1906]: [  OK  ] Started Daily Cleanup of Temporary Directories.
Jul 17 13:38:48 targets-host container target18[1906]: [  OK  ] Reached target Timers.
Jul 17 13:38:48 targets-host container target18[1906]: [  OK  ] Listening on D-Bus System Message Bus Socket.
Jul 17 13:38:48 targets-host container target18[1906]: [  OK  ] Reached target Sockets.
Jul 17 13:38:48 targets-host container target18[1906]: [  OK  ] Reached target Basic System.
Jul 17 13:38:48 targets-host container target18[1906]:          Starting Name Service Cache Daemon...
Jul 17 13:38:48 targets-host container target18[1906]:          Starting DHCP Client...
Jul 17 13:38:49 targets-host container target18[1906]: [  OK  ] Started Flush Journal to Persistent Storage.
Jul 17 13:38:49 targets-host container target18[1906]:          Starting Create Volatile Files and Directories...
Jul 17 13:38:50 targets-host container target18[1906]: [  OK  ] Started Create Volatile Files and Directories.
Jul 17 13:38:54 targets-host container target18[1906]: [  OK  ] Started D-Bus System Message Bus.
Jul 17 13:38:58 targets-host container target18[1906]: [  OK  ] Started Name Service Cache Daemon.
Jul 17 13:38:58 targets-host container target18[1906]: [  OK  ] Reached target Host and Network Name Lookups.
Jul 17 13:38:58 targets-host container target18[1906]: [  OK  ] Reached target User and Group Name Lookups.
Jul 17 13:38:58 targets-host container target18[1906]:          Starting Login Service...
Jul 17 13:39:00 targets-host container target18[1906]: [  OK  ] Started Login Service.
Jul 17 13:39:00 targets-host container target18[1906]: [  OK  ] Started Networking Setup.
Jul 17 13:39:00 targets-host container target18[1906]:          Starting Extra networking commands....
Jul 17 13:39:02 targets-host container target18[1906]: [  OK  ] Started Extra networking commands..
Jul 17 13:39:09 targets-host systemd[1]: container@target18.service: Start operation timed out. Terminating.
Jul 17 13:39:20 targets-host container target18[1906]: [1.8K blob data]
Jul 17 13:39:20 targets-host container target18[1906]: [  OK  ] Stopped Name Service Cache Daemon.
Jul 17 13:39:22 targets-host container target18[1906]:          Starting Name Service Cache Daemon...
Jul 17 13:39:28 targets-host container target18[1906]: [515B blob data]
Jul 17 13:39:28 targets-host container target18[1906]: [  OK  ] Reached target Network.
Jul 17 13:39:28 targets-host container target18[1906]:          Starting Nginx Web Server...
Jul 17 13:39:29 targets-host container target18[1906]:          Starting Permit User Sessions...
Jul 17 13:39:29 targets-host container target18[1906]:          Starting Dnsmasq Daemon...
Jul 17 13:39:29 targets-host container target18[1906]: [  OK  ] Reached target Network is Online.
Jul 17 13:39:30 targets-host container target18[1906]: [  OK  ] Started Permit User Sessions.
Jul 17 13:39:30 targets-host container target18[1906]: [  OK  ] Started Console Getty.
Jul 17 13:39:30 targets-host container target18[1906]: [  OK  ] Reached target Login Prompts.
Jul 17 13:39:37 targets-host container target18[1906]: [2B blob data]
Jul 17 13:39:37 targets-host container target18[1906]: [1B blob data]
Jul 17 13:39:37 targets-host container target18[1906]: <<< Welcome to NixOS 19.03.172979.8634c3b6199 (x86_64) - console >>>
Jul 17 13:39:37 targets-host container target18[1906]: [1B blob data]
Jul 17 13:39:37 targets-host container target18[1906]: Run `nixos-help` for the NixOS manual.
Jul 17 13:39:37 targets-host container target18[1906]: [1B blob data]
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: State 'stop-sigterm' timed out. Killing.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 1906 (systemd-nspawn) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 2816 (systemd) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 23579 (systemd-journal) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 31045 (dhcpcd) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 25020 (dbus-daemon) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 25659 (systemd-logind) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 32311 (nscd) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 3336 (nginx) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 3975 (nginx) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 2755 (dnsmasq) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 31530 (agetty) with signal SIGKILL.
Jul 17 13:40:39 targets-host container target18[1906]: target18 login:
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Main process exited, code=killed, status=9/KILL
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 2816 (systemd) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 31045 (dhcpcd) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 25020 (dbus-daemon) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 3975 (nginx) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 2755 (dnsmasq) with signal SIGKILL.
Jul 17 13:40:39 targets-host systemd[1]: container@target18.service: Killing process 31530 (agetty) with signal SIGKILL.
Jul 17 13:40:40 targets-host systemd[1]: container@target18.service: Failed with result 'timeout'.
Jul 17 13:40:40 targets-host systemd[1]: Failed to start Container 'target18'.
Jul 17 13:40:40 targets-host systemd[1]: container@target18.service: Consumed 10.513s CPU time
Jul 17 13:40:40 targets-host kernel: br0: port 2(vb-target18) entered disabled state
Jul 17 13:40:40 targets-host systemd[1]: container@target18.service: Service RestartSec=100ms expired, scheduling restart.
Jul 17 13:40:40 targets-host systemd[1]: container@target18.service: Scheduled restart job, restart counter is at 1.
Jul 17 13:40:40 targets-host systemd[1]: Stopped Container 'target18'.
Jul 17 13:40:40 targets-host systemd[1]: container@target18.service: Consumed 10.513s CPU time
Jul 17 13:40:40 targets-host systemd[1]: Starting Container 'target18'...
Jul 17 13:40:41 targets-host kernel: device vb-target18 left promiscuous mode
Jul 17 13:40:41 targets-host kernel: br0: port 2(vb-target18) entered disabled state
Jul 17 13:40:45 targets-host container target18[12470]: Spawning container target18 on /var/lib/containers/target18.
Jul 17 13:40:45 targets-host container target18[12470]: Press ^] three times within 1s to kill container.
Jul 17 13:40:47 targets-host kernel: IPv6: ADDRCONF(NETDEV_UP): vb-target18: link is not ready
Jul 17 13:40:47 targets-host kernel: br0: port 31(vb-target18) entered blocking state
Jul 17 13:40:47 targets-host kernel: br0: port 31(vb-target18) entered disabled state
Jul 17 13:40:47 targets-host kernel: device vb-target18 entered promiscuous mode
Jul 17 13:40:47 targets-host kernel: br0: port 31(vb-target18) entered blocking state
Jul 17 13:40:47 targets-host kernel: br0: port 31(vb-target18) entered forwarding state
Jul 17 13:40:47 targets-host kernel: br0: port 31(vb-target18) entered disabled state
Jul 17 13:40:49 targets-host container target18[12470]: Failed to register machine: Machine 'target18' already exists
Jul 17 13:40:50 targets-host kernel: br0: port 31(vb-target18) entered disabled state
Jul 17 13:40:50 targets-host kernel: device vb-target18 left promiscuous mode
Jul 17 13:40:50 targets-host kernel: br0: port 31(vb-target18) entered disabled state
Jul 17 13:40:51 targets-host systemd[1]: container@target18.service: Main process exited, code=exited, status=1/FAILURE
Jul 17 13:40:51 targets-host systemd[1]: container@target18.service: Failed with result 'exit-code'.
Jul 17 13:40:51 targets-host systemd[1]: Failed to start Container 'target18'.
Jul 17 13:40:51 targets-host systemd[1]: container@target18.service: Consumed 637ms CPU time
Jul 17 13:40:51 targets-host systemd[1]: container@target18.service: Service RestartSec=100ms expired, scheduling restart.
Jul 17 13:40:51 targets-host systemd[1]: container@target18.service: Scheduled restart job, restart counter is at 2.
Jul 17 13:40:52 targets-host systemd[1]: Stopped Container 'target18'.
Jul 17 13:40:52 targets-host systemd[1]: container@target18.service: Consumed 637ms CPU time
Jul 17 13:40:52 targets-host systemd[1]: Starting Container 'target18'...
Jul 17 13:40:55 targets-host container target18[14004]: Spawning container target18 on /var/lib/containers/target18.
Jul 17 13:40:55 targets-host container target18[14004]: Press ^] three times within 1s to kill container.
Jul 17 13:40:56 targets-host kernel: IPv6: ADDRCONF(NETDEV_UP): vb-target18: link is not ready
Jul 17 13:40:56 targets-host kernel: br0: port 2(vb-target18) entered blocking state
Jul 17 13:40:56 targets-host kernel: br0: port 2(vb-target18) entered disabled state
Jul 17 13:40:56 targets-host kernel: device vb-target18 entered promiscuous mode
Jul 17 13:40:56 targets-host kernel: br0: port 2(vb-target18) entered blocking state
Jul 17 13:40:56 targets-host kernel: br0: port 2(vb-target18) entered forwarding state
Jul 17 13:40:57 targets-host kernel: br0: port 2(vb-target18) entered disabled state
Jul 17 13:40:59 targets-host container target18[14004]: Failed to register machine: Machine 'target18' already exists
Jul 17 13:40:59 targets-host container target18[14004]: Parent died too early
Jul 17 13:40:59 targets-host kernel: br0: port 2(vb-target18) entered disabled state
Jul 17 13:40:59 targets-host kernel: device vb-target18 left promiscuous mode
Jul 17 13:40:59 targets-host kernel: br0: port 2(vb-target18) entered disabled state
Jul 17 13:41:01 targets-host systemd[1]: container@target18.service: Failed with result 'exit-code'.
Jul 17 13:41:01 targets-host systemd[1]: Failed to start Container 'target18'.
Jul 17 13:41:08 targets-host container target18[15779]: Spawning container target18 on /var/lib/containers/target18.
Jul 17 13:41:08 targets-host container target18[15779]: Press ^] three times within 1s to kill container.
Jul 17 13:41:08 targets-host kernel: IPv6: ADDRCONF(NETDEV_UP): vb-target18: link is not ready
Jul 17 13:41:08 targets-host kernel: br0: port 44(vb-target18) entered blocking state
Jul 17 13:41:08 targets-host kernel: br0: port 44(vb-target18) entered disabled state
Jul 17 13:41:08 targets-host kernel: device vb-target18 entered promiscuous mode
Jul 17 13:41:08 targets-host kernel: br0: port 44(vb-target18) entered blocking state
Jul 17 13:41:08 targets-host kernel: br0: port 44(vb-target18) entered forwarding state
Jul 17 13:41:09 targets-host kernel: br0: port 44(vb-target18) entered disabled state
Jul 17 13:41:10 targets-host container target18[15779]: Failed to register machine: Machine 'target18' already exists
Jul 17 13:41:10 targets-host kernel: br0: port 44(vb-target18) entered disabled state
Jul 17 13:41:10 targets-host kernel: device vb-target18 left promiscuous mode
Jul 17 13:41:10 targets-host kernel: br0: port 44(vb-target18) entered disabled state
Jul 17 13:41:11 targets-host systemd[1]: container@target18.service: Main process exited, code=exited, status=1/FAILURE
Jul 17 13:41:11 targets-host systemd[1]: container@target18.service: Failed with result 'exit-code'.
Jul 17 13:41:11 targets-host systemd[1]: Failed to start Container 'target18'.
Jul 17 13:41:11 targets-host systemd[1]: container@target18.service: Consumed 824ms CPU time
Jul 17 13:41:11 targets-host systemd[1]: container@target18.service: Service RestartSec=100ms expired, scheduling restart.
Jul 17 13:41:11 targets-host systemd[1]: container@target18.service: Scheduled restart job, restart counter is at 4.
Jul 17 13:41:12 targets-host systemd[1]: Stopped Container 'target18'.
Jul 17 13:41:12 targets-host systemd[1]: container@target18.service: Consumed 824ms CPU time
Jul 17 13:41:12 targets-host systemd[1]: Starting Container 'target18'...
Jul 17 13:41:17 targets-host container target18[17081]: Spawning container target18 on /var/lib/containers/target18.
Jul 17 13:41:17 targets-host container target18[17081]: Press ^] three times within 1s to kill container.
Jul 17 13:41:18 targets-host kernel: IPv6: ADDRCONF(NETDEV_UP): vb-target18: link is not ready
Jul 17 13:41:18 targets-host kernel: br0: port 12(vb-target18) entered blocking state
Jul 17 13:41:18 targets-host kernel: br0: port 12(vb-target18) entered disabled state
Jul 17 13:41:18 targets-host kernel: device vb-target18 entered promiscuous mode
Jul 17 13:41:18 targets-host kernel: br0: port 12(vb-target18) entered blocking state
Jul 17 13:41:18 targets-host kernel: br0: port 12(vb-target18) entered forwarding state
Jul 17 13:41:19 targets-host kernel: br0: port 12(vb-target18) entered disabled state
Jul 17 13:41:22 targets-host container target18[17081]: Failed to register machine: Machine 'target18' already exists
Jul 17 13:41:22 targets-host kernel: br0: port 12(vb-target18) entered disabled state
Jul 17 13:41:22 targets-host kernel: device vb-target18 left promiscuous mode
Jul 17 13:41:22 targets-host kernel: br0: port 12(vb-target18) entered disabled state
Jul 17 13:41:22 targets-host systemd[1]: container@target18.service: Main process exited, code=exited, status=1/FAILURE
Jul 17 13:41:22 targets-host systemd[1]: container@target18.service: Failed with result 'exit-code'.
Jul 17 13:41:22 targets-host systemd[1]: Failed to start Container 'target18'.
Jul 17 13:41:22 targets-host systemd[1]: container@target18.service: Consumed 812ms CPU time
Jul 17 13:41:22 targets-host systemd[1]: container@target18.service: Service RestartSec=100ms expired, scheduling restart.
Jul 17 13:41:22 targets-host systemd[1]: container@target18.service: Scheduled restart job, restart counter is at 5.
Jul 17 13:41:22 targets-host systemd[1]: Stopped Container 'target18'.
Jul 17 13:41:22 targets-host systemd[1]: container@target18.service: Consumed 812ms CPU time
Jul 17 13:41:22 targets-host systemd[1]: Starting Container 'target18'...
Jul 17 13:41:28 targets-host container target18[18360]: Spawning container target18 on /var/lib/containers/target18.
Jul 17 13:41:28 targets-host container target18[18360]: Press ^] three times within 1s to kill container.
Jul 17 13:41:28 targets-host kernel: IPv6: ADDRCONF(NETDEV_UP): vb-target18: link is not ready
Jul 17 13:41:28 targets-host kernel: br0: port 9(vb-target18) entered blocking state
Jul 17 13:41:28 targets-host kernel: br0: port 9(vb-target18) entered disabled state
Jul 17 13:41:28 targets-host kernel: device vb-target18 entered promiscuous mode
Jul 17 13:41:28 targets-host kernel: br0: port 9(vb-target18) entered blocking state
Jul 17 13:41:28 targets-host kernel: br0: port 9(vb-target18) entered forwarding state
Jul 17 13:41:29 targets-host kernel: br0: port 9(vb-target18) entered disabled state
Jul 17 13:41:32 targets-host container target18[18360]: Failed to register machine: Machine 'target18' already exists
...
```
then it's trapped in some loop. the same lines over and over again...

I see no reason for this. I think there are still limits present that needs to be raised. Hardware should be no problem since i have tested it on a 16 core Xeon and 48 GB RAM computer!

See the full syslog:
[journal.log](https://github.com/NixOS/nixpkgs/files/3403671/journal.log) (25MB)

### Steps to reproduce

Build ISO image and create bootable USB drive. You might need 25 GB RAM or a lot of SWAP!

Then just boot from the USB drive! (everything in ramdisk, computer will remain untouched)

https://gist.github.com/davidak/7d099b7ad4b23f144e4e8fed07e0d4f6

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.49, NixOS, 19.03.172866.4649b6ef4b5 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.172979.8634c3b6199, nixos-hardware, nixos-unstable-19.09pre183392.83ba5afcc96"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65001
