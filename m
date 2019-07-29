From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start 100 nixos-containers
Date: Mon, 29 Jul 2019 16:00:01 +0000
Message-ID: <65001.c516052770@nixpkgs.nixlore.dev>
In-Reply-To: <65001@nixpkgs.nixlore.dev>
References: <65001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65001#issuecomment-516052770
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tee: /proc/self/fd/10: No such device or address` still appears with the workaround, so probably not the reason for the issue.

Same with `Failed to install release agent, ignoring: No such file or directory`.

When comparing the log of the failing system and the working one, most lines are identical. The relevant information seem to be:

`systemd[1]: container@target18.service: Start operation timed out. Terminating.`

After that, systemd starts to kill container processes!
```
...
container target18[]: [  OK  ] Started Networking Setup.
container target18[]:          Starting Extra networking commands....
container target18[]: [  OK  ] Started Extra networking commands..
systemd[1]: container@target18.service: Start operation timed out. Terminating.
container target18[]: [1.8K blob data]
container target18[]: [  OK  ] Stopped Name Service Cache Daemon.
container target18[]:          Starting Name Service Cache Daemon...
container target18[]: [515B blob data]
container target18[]: [  OK  ] Reached target Network.
container target18[]:          Starting Nginx Web Server...
container target18[]:          Starting Permit User Sessions...
container target18[]:          Starting Dnsmasq Daemon...
container target18[]: [  OK  ] Reached target Network is Online.
container target18[]: [  OK  ] Started Permit User Sessions.
container target18[]: [  OK  ] Started Console Getty.
container target18[]: [  OK  ] Reached target Login Prompts.
container target18[]: [2B blob data]
container target18[]: [1B blob data]
container target18[]: <<< Welcome to NixOS 19.03.172979.8634c3b6199 (x86_64) - console >>>
container target18[]: [1B blob data]
container target18[]: Run `nixos-help` for the NixOS manual.
container target18[]: [1B blob data]
systemd[1]: container@target18.service: State 'stop-sigterm' timed out. Killing.
systemd[1]: container@target18.service: Killing process  (systemd-nspawn) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 2816 (systemd) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 23579 (systemd-journal) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 31045 (dhcpcd) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 25020 (dbus-daemon) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 25659 (systemd-logind) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 32311 (nscd) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 3336 (nginx) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 3975 (nginx) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 2755 (dnsmasq) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 31530 (agetty) with signal SIGKILL.
container target18[]: target18 login:
systemd[1]: container@target18.service: Main process exited, code=killed, status=9/KILL
systemd[1]: container@target18.service: Killing process 2816 (systemd) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 31045 (dhcpcd) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 25020 (dbus-daemon) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 3975 (nginx) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 2755 (dnsmasq) with signal SIGKILL.
systemd[1]: container@target18.service: Killing process 31530 (agetty) with signal SIGKILL.
systemd[1]: container@target18.service: Failed with result 'timeout'.
systemd[1]: Failed to start Container 'target18'.
```
For comparison the log on the working system with workaround:
```
...
container target18[]: [  OK  ] Started Networking Setup.
container target18[]: [  OK  ] Started Journal Service.
container target18[]:          Starting Flush Journal to Persistent Storage...
container target18[]: [  OK  ] Reached target System Initialization.
container target18[]: [  OK  ] Started Daily Cleanup of Temporary Directories.
container target18[]: [  OK  ] Reached target Timers.
container target18[]: [  OK  ] Listening on SSH Socket.
container target18[]: [  OK  ] Listening on D-Bus System Message Bus Socket.
container target18[]: [  OK  ] Reached target Sockets.
container target18[]: [  OK  ] Reached target Basic System.
container target18[]:          Starting Extra networking commands....
container target18[]:          Starting Name Service Cache Daemon...
container target18[]:          Starting DHCP Client...
container target18[]: [  OK  ] Started Extra networking commands..
container target18[]: [  OK  ] Started Flush Journal to Persistent Storage.
container target18[]:          Starting Create Volatile Files and Directories...
container target18[]: [  OK  ] Started Create Volatile Files and Directories.
container target18[]: [  OK  ] Started D-Bus System Message Bus.
container target18[]: [  OK  ] Started Name Service Cache Daemon.
container target18[]: [  OK  ] Reached target Host and Network Name Lookups.
container target18[]: [  OK  ] Reached target User and Group Name Lookups.
container target18[]:          Starting Login Service...
container target18[]: [  OK  ] Started Login Service.
container target18[]: [381B blob data]
container target18[]: [  OK  ] Stopped Name Service Cache Daemon.
container target18[]:          Starting Name Service Cache Daemon...
container target18[]: [  OK  ] Started DHCP Client.
container target18[]: [  OK  ] Reached target Network.
container target18[]:          Starting Nginx Web Server...
container target18[]:          Starting Dnsmasq Daemon...
container target18[]:          Starting Permit User Sessions...
container target18[]: [  OK  ] Reached target Network is Online.
container target18[]: [  OK  ] Started Name Service Cache Daemon.
container target18[]: [  OK  ] Started Permit User Sessions.
container target18[]: [  OK  ] Started Console Getty.
container target18[]: [  OK  ] Reached target Login Prompts.
container target18[]: [  OK  ] Started Nginx Web Server.
container target18[]: [  OK  ] Started Dnsmasq Daemon.
container target18[]: [  OK  ] Reached target Multi-User System.
systemd[1]: Started Container 'target18'.
container target18[]: [2B blob data]
container target18[]: [1B blob data]
container target18[]: <<< Welcome to NixOS 19.03.172979.8634c3b6199 (x86_64) - console >>>
container target18[]: [1B blob data]
container target18[]: Run `nixos-help` for the NixOS manual.
container target18[]: [1B blob data]
```
I don't see anything helpful in `strace` output, but here it is: [strace.txt](https://github.com/NixOS/nixpkgs/files/3443119/strace.txt)
