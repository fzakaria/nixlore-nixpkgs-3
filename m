From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't start 200 nixos-containers
Date: Mon, 02 Sep 2019 21:52:51 +0000
Message-ID: <67970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67970
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

This is a follow-up to https://github.com/NixOS/nixpkgs/issues/65001. With my fix merged, i'm able to start 170 nixos-containers.

My end goal is to have 10000 containers, but for now, the next milestone is 200. I also explore LXC as an alternative since [nixos-generators](https://github.com/nix-community/nixos-generators) supports it now!

When starting 200 containers, 44 fail to start.

| started | failed |
| - | - |
| 500 | [Kernel panic](https://chaos.social/@davidak/102736322241613109) |
| 400 | 165 |
| 300 | 55 |
| 200 | 44 |
| 190 | 20 |
| 180 | 7 |
| 170 | 0 |

Here is the log of one failed unit:

  Click to expand
<pre>
-- Logs begin at Mon 2019-09-02 21:13:37 UTC, end at Mon 2019-09-02 21:28:47 UTC. --
Sep 02 21:13:52 targets-host systemd[1]: Starting Container 'target101'...
Sep 02 21:13:58 targets-host container target101[2702]: Spawning container target101 on /var/lib/containers/target101.
Sep 02 21:13:58 targets-host container target101[2702]: Press ^] three times within 1s to kill container.
Sep 02 21:14:04 targets-host container target101[2702]: <<< NixOS Stage 2 >>>
Sep 02 21:14:19 targets-host container target101[2702]: tee: /proc/self/fd/10: No such device or address
Sep 02 21:15:41 targets-host container target101[2702]: starting systemd...
Sep 02 21:15:44 targets-host container target101[2702]: systemd 239 running in system mode. (+PAM +AUDIT -SELINUX +IMA +APPARMOR +SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ +LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD +IDN2 -IDN +PCRE2 default-hierarchy=hybrid)
Sep 02 21:15:44 targets-host container target101[2702]: Detected virtualization systemd-nspawn.
Sep 02 21:15:44 targets-host container target101[2702]: Detected architecture x86-64.
Sep 02 21:15:44 targets-host container target101[2702]: [1B blob data]
Sep 02 21:15:44 targets-host container target101[2702]: Welcome to NixOS 19.03.173391.0715f2f1a9b (Koi)!
Sep 02 21:15:44 targets-host container target101[2702]: [1B blob data]
Sep 02 21:15:44 targets-host container target101[2702]: Set hostname to <target101>.
Sep 02 21:15:44 targets-host container target101[2702]: Initializing machine ID from container UUID.
Sep 02 21:15:44 targets-host container target101[2702]: Failed to install release agent, ignoring: No such file or directory
Sep 02 21:15:49 targets-host container target101[2702]: File /nix/store/679k7dlwk5iifgdynxmi3r48ii7fgifd-systemd-239.20190219/example/systemd/system/systemd-journald.service:36 configures an IP firewall (IPAddressDeny=any), but the local system does not support BPF/cgroup based firewalling.
Sep 02 21:15:49 targets-host container target101[2702]: Proceeding WITHOUT firewalling in effect! (This warning is only shown for the first loaded unit using IP firewalling.)
Sep 02 21:15:52 targets-host container target101[2702]: [  OK  ] Reached target Swap.
Sep 02 21:15:52 targets-host container target101[2702]: [  OK  ] Started Dispatch Password Requests to Console Directory Watch.
Sep 02 21:15:52 targets-host container target101[2702]: [  OK  ] Listening on Journal Socket.
Sep 02 21:15:52 targets-host container target101[2702]:          Mounting Huge Pages File System...
Sep 02 21:15:52 targets-host container target101[2702]: [  OK  ] Created slice User and Session Slice.
Sep 02 21:15:52 targets-host container target101[2702]:          Starting Apply Kernel Variables...
Sep 02 21:15:52 targets-host container target101[2702]: [  OK  ] Listening on Journal Socket (/dev/log).
Sep 02 21:15:52 targets-host container target101[2702]: [  OK  ] Listening on initctl Compatibility Named Pipe.
Sep 02 21:15:52 targets-host container target101[2702]:          Mounting POSIX Message Queue File System...
Sep 02 21:15:52 targets-host container target101[2702]: [  OK  ] Created slice system-getty.slice.
Sep 02 21:15:52 targets-host container target101[2702]: [  OK  ] Reached target All Network Interfaces (deprecated).
Sep 02 21:15:52 targets-host container target101[2702]: [  OK  ] Started Forward Password Requests to Wall Directory Watch.
Sep 02 21:15:53 targets-host container target101[2702]:          Starting Update UTMP about System Boot/Shutdown...
Sep 02 21:15:53 targets-host container target101[2702]: [  OK  ] Reached target Remote File Systems.
Sep 02 21:15:53 targets-host container target101[2702]: [  OK  ] Reached target Paths.
Sep 02 21:15:53 targets-host container target101[2702]:          Starting Journal Service...
Sep 02 21:15:53 targets-host container target101[2702]: [  OK  ] Reached target Local File Systems (Pre).
Sep 02 21:15:53 targets-host container target101[2702]: [  OK  ] Reached target Local File Systems.
Sep 02 21:15:53 targets-host container target101[2702]:          Starting Rebuild Journal Catalog...
Sep 02 21:15:53 targets-host container target101[2702]: [  OK  ] Reached target Slices.
Sep 02 21:15:54 targets-host container target101[2702]: [  OK  ] Mounted Huge Pages File System.
Sep 02 21:15:55 targets-host container target101[2702]: [  OK  ] Mounted POSIX Message Queue File System.
Sep 02 21:15:58 targets-host container target101[2702]: [  OK  ] Started Update UTMP about System Boot/Shutdown.
Sep 02 21:15:59 targets-host container target101[2702]: [  OK  ] Started Apply Kernel Variables.
Sep 02 21:15:59 targets-host container target101[2702]:          Starting Networking Setup...
Sep 02 21:15:59 targets-host container target101[2702]: [  OK  ] Started Journal Service.
Sep 02 21:15:59 targets-host container target101[2702]:          Starting Flush Journal to Persistent Storage...
Sep 02 21:15:59 targets-host container target101[2702]: [  OK  ] Started Rebuild Journal Catalog.
Sep 02 21:16:00 targets-host container target101[2702]:          Starting Update is Completed...
Sep 02 21:16:02 targets-host container target101[2702]: [  OK  ] Started Flush Journal to Persistent Storage.
Sep 02 21:16:02 targets-host container target101[2702]: [  OK  ] Started Update is Completed.
Sep 02 21:16:02 targets-host container target101[2702]: [  OK  ] Reached target System Initialization.
Sep 02 21:16:02 targets-host container target101[2702]: [  OK  ] Listening on SSH Socket.
Sep 02 21:16:02 targets-host container target101[2702]: [  OK  ] Listening on D-Bus System Message Bus Socket.
Sep 02 21:16:02 targets-host container target101[2702]: [  OK  ] Reached target Sockets.
Sep 02 21:16:02 targets-host container target101[2702]: [  OK  ] Reached target Basic System.
Sep 02 21:16:02 targets-host container target101[2702]:          Starting Name Service Cache Daemon...
Sep 02 21:16:02 targets-host container target101[2702]:          Starting DHCP Client...
Sep 02 21:16:02 targets-host container target101[2702]: [  OK  ] Started Daily Cleanup of Temporary Directories.
Sep 02 21:16:02 targets-host container target101[2702]: [  OK  ] Reached target Timers.
Sep 02 21:16:03 targets-host container target101[2702]:          Starting Create Volatile Files and Directories...
Sep 02 21:16:06 targets-host container target101[2702]: [  OK  ] Started Create Volatile Files and Directories.
Sep 02 21:16:17 targets-host container target101[2702]: [856B blob data]
Sep 02 21:16:24 targets-host container target101[2702]: [523B blob data]
Sep 02 21:16:24 targets-host container target101[2702]: [  OK  ] Reached target User and Group Name Lookups.
Sep 02 21:16:24 targets-host container target101[2702]:          Starting Login Service...
Sep 02 21:16:24 targets-host container target101[2702]: [  OK  ] Reached target Host and Network Name Lookups.
Sep 02 21:16:27 targets-host container target101[2702]: [  OK  ] Started Login Service.
Sep 02 21:16:31 targets-host container target101[2702]: [  OK  ] Started Networking Setup.
Sep 02 21:16:32 targets-host container target101[2702]:          Starting Extra networking commands....
Sep 02 21:16:33 targets-host container target101[2702]: [  OK  ] Started Extra networking commands..
Sep 02 21:17:01 targets-host container target101[2702]: [3.0K blob data]
Sep 02 21:17:01 targets-host container target101[2702]: [  OK  ] Reached target Network.
Sep 02 21:17:02 targets-host container target101[2702]:          Starting Nginx Web Server...
Sep 02 21:17:02 targets-host container target101[2702]:          Starting Dnsmasq Daemon...
Sep 02 21:17:02 targets-host container target101[2702]:          Starting Permit User Sessions...
Sep 02 21:17:02 targets-host container target101[2702]: [  OK  ] Reached target Network is Online.
Sep 02 21:17:03 targets-host container target101[2702]: [FAILED] Failed to start Permit User Sessions.
Sep 02 21:17:03 targets-host container target101[2702]: See 'systemctl status systemd-user-sessions.service' for details.
Sep 02 21:17:03 targets-host container target101[2702]: [  OK  ] Started Console Getty.
Sep 02 21:17:03 targets-host container target101[2702]: [  OK  ] Reached target Login Prompts.
Sep 02 21:17:03 targets-host container target101[2702]: [FAILED] Failed to start Nginx Web Server.
Sep 02 21:17:03 targets-host container target101[2702]: See 'systemctl status nginx.service' for details.
Sep 02 21:17:10 targets-host container target101[89675]: /nix/store/cinw572b38aln37glr0zb8lxwrgaffl4-bash-4.4-p23/bin/bash: /nix/store/nh6qsmg2vyzpyf3sykgr9m2dnblcp42m-unit-script-container_target101-post-start: Too many open files
Sep 02 21:17:10 targets-host systemd[1]: container@target101.service: Control process exited, code=exited status=1
Sep 02 21:17:10 targets-host container target101[2702]: [2B blob data]
Sep 02 21:17:10 targets-host container target101[2702]: [1B blob data]
Sep 02 21:17:10 targets-host container target101[2702]: <<< Welcome to NixOS 19.03.173391.0715f2f1a9b (x86_64) - console >>>
Sep 02 21:17:10 targets-host container target101[2702]: [1B blob data]
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: State 'stop-sigterm' timed out. Killing.
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Killing process 2702 (systemd-nspawn) with signal SIGKILL.
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Killing process 4304 (systemd) with signal SIGKILL.
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Killing process 61039 (systemd-journal) with signal SIGKILL.
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Killing process 69063 (nscd) with signal SIGKILL.
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Killing process 87303 (dhcpcd) with signal SIGKILL.
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Killing process 70447 (dbus-daemon) with signal SIGKILL.
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Killing process 73971 (systemd-logind) with signal SIGKILL.
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Killing process 87899 (agetty) with signal SIGKILL.
Sep 02 21:18:40 targets-host container target101[2702]: target101 login:
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Main process exited, code=killed, status=9/KILL
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Failed with result 'exit-code'.
Sep 02 21:18:40 targets-host systemd[1]: Failed to start Container 'target101'.
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Consumed 10.140s CPU time
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Service RestartSec=100ms expired, scheduling restart.
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Scheduled restart job, restart counter is at 1.
Sep 02 21:18:40 targets-host systemd[1]: Stopped Container 'target101'.
Sep 02 21:18:40 targets-host systemd[1]: container@target101.service: Consumed 10.143s CPU time
Sep 02 21:18:40 targets-host systemd[1]: Starting Container 'target101'...
Sep 02 21:18:41 targets-host container target101[100753]: Spawning container target101 on /var/lib/containers/target101.
Sep 02 21:18:41 targets-host container target101[100753]: Press ^] three times within 1s to kill container.
Sep 02 21:18:41 targets-host container target101[100753]: Failed to register machine: Machine 'target101' already exists
Sep 02 21:18:41 targets-host container target101[100753]: Parent died too early
Sep 02 21:18:42 targets-host systemd[1]: container@target101.service: Main process exited, code=exited, status=1/FAILURE
Sep 02 21:18:42 targets-host systemd[1]: container@target101.service: Failed with result 'exit-code'.
Sep 02 21:18:42 targets-host systemd[1]: Failed to start Container 'target101'.
Sep 02 21:18:42 targets-host systemd[1]: container@target101.service: Consumed 532ms CPU time
Sep 02 21:18:42 targets-host systemd[1]: container@target101.service: Service RestartSec=100ms expired, scheduling restart.
Sep 02 21:18:42 targets-host systemd[1]: container@target101.service: Scheduled restart job, restart counter is at 2.
Sep 02 21:18:42 targets-host systemd[1]: Stopped Container 'target101'.
Sep 02 21:18:42 targets-host systemd[1]: container@target101.service: Consumed 532ms CPU time
Sep 02 21:18:42 targets-host systemd[1]: Starting Container 'target101'...
Sep 02 21:18:43 targets-host container target101[101043]: Spawning container target101 on /var/lib/containers/target101.
Sep 02 21:18:43 targets-host container target101[101043]: Press ^] three times within 1s to kill container.
Sep 02 21:18:43 targets-host container target101[101043]: Failed to register machine: Machine 'target101' already exists
Sep 02 21:18:43 targets-host container target101[101043]: Parent died too early
Sep 02 21:18:44 targets-host systemd[1]: container@target101.service: Main process exited, code=exited, status=1/FAILURE
Sep 02 21:18:44 targets-host systemd[1]: container@target101.service: Failed with result 'exit-code'.
Sep 02 21:18:44 targets-host systemd[1]: Failed to start Container 'target101'.
Sep 02 21:18:44 targets-host systemd[1]: container@target101.service: Consumed 431ms CPU time
Sep 02 21:18:44 targets-host systemd[1]: container@target101.service: Service RestartSec=100ms expired, scheduling restart.
Sep 02 21:18:44 targets-host systemd[1]: container@target101.service: Scheduled restart job, restart counter is at 3.
Sep 02 21:18:44 targets-host systemd[1]: Stopped Container 'target101'.
Sep 02 21:18:44 targets-host systemd[1]: container@target101.service: Consumed 431ms CPU time
</pre>

I will debug this further. For now this issue serves as note about the current state and a call for ideas what to check. Any hints welcome!

The hardware should not be a problem. It's a Workstation with Intel i9-9900K (16x 4 GHz) and 32 GB RAM.

**To Reproduce**
Steps to reproduce the behavior:
1. create iso and boot as described in https://gist.github.com/davidak/7d099b7ad4b23f144e4e8fed07e0d4f6
2. see `journalctl -f` for errors
3. see `systemctl --failed` if container units are in failed state

**Expected behavior**
NixOS should not limit the number of containers, only hardware should.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
[root@targets-host:~]# nix run nixpkgs.nix-info -c nix-info -m
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels/nixos' does not exist, ignoring
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
```
https://github.com/nix-community/nixos-generators/issues/37 ;)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: nixos/modules/virtualisation/containers.nix
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67970
