From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mosh/tmux/screen broken in NixOS 18.04
Date: Sat, 03 Mar 2018 13:54:12 +0000
Message-ID: <36247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36247
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On the current NixOS master I am only able to log on with mosh via the root user. This is true both from remote machines connecting to the NixOS server and from the same machine.

Mosh works as expected in NixOS 17.09. In trying to isolate the issue I backported the Mosh version from the master to 17.09 and it worked fine there. I'm not sure how to proceed.

### Steps to reproduce

configuration.nix:
```programs.mosh.enable = true```

Mosh works as expected and the following log is produced only when logging on as root:
```$ mosh root@localhost```
```
Mar 03 14:36:06 nixos sshd[24460]: Connection from 127.0.0.1 port 47512 on 127.0.0.1 port 22
Mar 03 14:36:06 nixos sshd[24460]: Postponed keyboard-interactive for root from 127.0.0.1 port 47512 ssh2 [preauth]
Mar 03 14:36:07 nixos sshd[24460]: Postponed keyboard-interactive/pam for root from 127.0.0.1 port 47512 ssh2 [preauth]
Mar 03 14:36:07 nixos sshd[24460]: Accepted keyboard-interactive/pam for root from 127.0.0.1 port 47512 ssh2
Mar 03 14:36:07 nixos sshd[24460]: pam_unix(sshd:session): session opened for user root by (uid=0)
Mar 03 14:36:07 nixos systemd[1]: Started Session 17 of user root.
Mar 03 14:36:07 nixos systemd-logind[1126]: New session 17 of user root.
Mar 03 14:36:07 nixos sshd[24460]: Starting session: command on pts/0 for root from 127.0.0.1 port 47512 id 0
Mar 03 14:36:07 nixos sshd[24460]: Received disconnect from 127.0.0.1 port 47512:11: disconnected by user
Mar 03 14:36:07 nixos sshd[24460]: Disconnected from user root 127.0.0.1 port 47512
Mar 03 14:36:07 nixos sshd[24460]: pam_unix(sshd:session): session closed for user root
```

Mosh never connects and the mosh process is not running when logging on with a normal user:
```$ mosh guest@localhost```
```mosh: Nothing received from server on UDP port 60001. (9 s without contact.) [To quit: Ctrl-^ .]```
```
Mar 03 14:30:15 nixos sshd[7717]: Connection from 127.0.0.1 port 47480 on 127.0.0.1 port 22
Mar 03 14:30:15 nixos sshd[7717]: Postponed keyboard-interactive for guest from 127.0.0.1 port 47480 ssh2 [preauth]
Mar 03 14:30:16 nixos sshd[7717]: Postponed keyboard-interactive/pam for guest from 127.0.0.1 port 47480 ssh2 [preauth]
Mar 03 14:30:16 nixos sshd[7717]: Accepted keyboard-interactive/pam for guest from 127.0.0.1 port 47480 ssh2
Mar 03 14:30:16 nixos sshd[7717]: pam_unix(sshd:session): session opened for user guest by (uid=0)
Mar 03 14:30:16 nixos systemd-logind[1126]: New session 6 of user guest.
Mar 03 14:30:16 nixos systemd[1]: Created slice User Slice of guest.
Mar 03 14:30:16 nixos systemd[1]: Starting User Manager for UID 1000...
Mar 03 14:30:16 nixos systemd[1]: Started Session 6 of user guest.
Mar 03 14:30:16 nixos systemd[7721]: pam_unix(systemd-user:session): session opened for user guest by (uid=0)
Mar 03 14:30:16 nixos systemd[7721]: Reached target Paths.
Mar 03 14:30:16 nixos systemd[7721]: Reached target Timers.
Mar 03 14:30:16 nixos systemd[7721]: Reached target Sockets.
Mar 03 14:30:16 nixos systemd[7721]: Reached target Basic System.
Mar 03 14:30:16 nixos systemd[1]: Started User Manager for UID 1000.
Mar 03 14:30:16 nixos sshd[7717]: User child is on pid 7727
Mar 03 14:30:16 nixos systemd[7721]: Starting SSH Agent...
Mar 03 14:30:16 nixos systemd[7721]: Started SSH Agent.
Mar 03 14:30:16 nixos systemd[7721]: Reached target Default.
Mar 03 14:30:16 nixos systemd[7721]: Startup finished in 22ms.
Mar 03 14:30:16 nixos sshd[7727]: Starting session: command on pts/2 for guest from 127.0.0.1 port 47480 id 0
Mar 03 14:30:16 nixos sshd[7727]: Received disconnect from 127.0.0.1 port 47480:11: disconnected by user
Mar 03 14:30:16 nixos sshd[7727]: Disconnected from user guest 127.0.0.1 port 47480
Mar 03 14:30:16 nixos sshd[7717]: pam_unix(sshd:session): session closed for user guest
Mar 03 14:30:16 nixos systemd[1]: session-6.scope: Killing process 7717 (sshd) with signal SIGTERM.
Mar 03 14:30:16 nixos systemd[1]: session-6.scope: Killing process 7727 (sshd) with signal SIGTERM.
Mar 03 14:30:16 nixos systemd[1]: session-6.scope: Killing process 7745 (mosh-server) with signal SIGTERM.
Mar 03 14:30:16 nixos systemd[1]: Stopping Session 6 of user guest.
Mar 03 14:30:16 nixos systemd[1]: Stopped Session 6 of user guest.
Mar 03 14:30:16 nixos systemd-logind[1126]: Removed session 6.
Mar 03 14:30:16 nixos systemd[1]: Stopping User Manager for UID 1000...
Mar 03 14:30:16 nixos systemd[7721]: Stopped target Default.
Mar 03 14:30:16 nixos systemd[7721]: Stopping SSH Agent...
Mar 03 14:30:16 nixos systemd[7721]: Stopped SSH Agent.
Mar 03 14:30:16 nixos systemd[7721]: Stopped target Basic System.
Mar 03 14:30:16 nixos systemd[7721]: Stopped target Timers.
Mar 03 14:30:16 nixos systemd[7721]: Stopped target Paths.
Mar 03 14:30:16 nixos systemd[7721]: Stopped target Sockets.
Mar 03 14:30:16 nixos systemd[7721]: Reached target Shutdown.
Mar 03 14:30:16 nixos systemd[7721]: Starting Exit the Session...
Mar 03 14:30:16 nixos systemd[7721]: Received SIGRTMIN+24 from PID 7746 (/nix/store/cb3s).
Mar 03 14:30:16 nixos systemd[1]: user@1000.service: Killing process 7746 (/nix/store/cb3s) with signal SIGKILL.
Mar 03 14:30:16 nixos systemd[1]: Stopped User Manager for UID 1000.
Mar 03 14:30:16 nixos systemd[1]: Removed slice User Slice of guest.
```

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.20, NixOS, 18.03.git.831ef47 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"unstable-18.03pre127921.9b25b9347d9, nixos-17.09.3008.c831224528c"`
 - nixpkgs: `/root/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36247
