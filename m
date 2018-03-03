From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosh/tmux/screen broken in NixOS 18.04
Date: Sat, 03 Mar 2018 17:25:54 +0000
Message-ID: <36247.c370164634@nixpkgs.nixlore.dev>
In-Reply-To: <36247@nixpkgs.nixlore.dev>
References: <36247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36247#issuecomment-370164634
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the suggestion. Mosh mosh works when performing those steps. However when closing the last terminal of the user owning mosh-server, the Mosh process is killed. On NixOS 17.09 it kept running.

It's not just Mosh. screen and tmux are broken in the same way. It seems it's really the issue which PR #16021 fixed that is back. KillUserProcesses is still set to "no" however.

```
$ ssh guest@192.168.190.128
Password:
Last login: Sun Oct  8 14:28:12 2017 from 192.168.190.1
```

```
Mar 03 18:16:56 nixos sshd[3292]: Connection from 192.168.190.1 port 31780 on 192.168.190.128 port 22
Mar 03 18:17:01 nixos sshd[3292]: Postponed keyboard-interactive/pam for guest from 192.168.190.1 port 31780 ssh2 [preauth]
Mar 03 18:17:01 nixos sshd[3292]: Accepted keyboard-interactive/pam for guest from 192.168.190.1 port 31780 ssh2
Mar 03 18:17:01 nixos sshd[3292]: pam_unix(sshd:session): session opened for user guest by (uid=0)
Mar 03 18:17:01 nixos systemd-logind[1149]: New session 3 of user guest.
Mar 03 18:17:01 nixos systemd[1]: Created slice User Slice of guest.
Mar 03 18:17:01 nixos systemd[1]: Starting User Manager for UID 1000...
Mar 03 18:17:01 nixos systemd[1]: Started Session 3 of user guest.
Mar 03 18:17:01 nixos systemd[3397]: pam_unix(systemd-user:session): session opened for user guest by (uid=0)
Mar 03 18:17:01 nixos systemd[3397]: Reached target Timers.
Mar 03 18:17:01 nixos systemd[3397]: Reached target Sockets.
Mar 03 18:17:01 nixos sshd[3292]: User child is on pid 3402
Mar 03 18:17:01 nixos systemd[3397]: Reached target Paths.
Mar 03 18:17:01 nixos sshd[3402]: Starting session: shell on pts/2 for guest from 192.168.190.1 port 31780 id 0
Mar 03 18:17:01 nixos systemd[3397]: Reached target Basic System.
Mar 03 18:17:01 nixos systemd[1]: Started User Manager for UID 1000.
Mar 03 18:17:01 nixos systemd[3397]: Starting SSH Agent...
Mar 03 18:17:01 nixos systemd[3397]: Started SSH Agent.
Mar 03 18:17:01 nixos systemd[3397]: Reached target Default.
Mar 03 18:17:01 nixos systemd[3397]: Startup finished in 21ms.
```

```
[guest@nixos:~]$ screen
$ top
[detached from 3603.pts-2.nixos]
[guest@nixos:~]$ exit
logout
Connection to 192.168.190.128 closed.
```

```
Mar 03 18:17:12 nixos sshd[3402]: Close session: user guest from 192.168.190.1 port 31780 id 0
Mar 03 18:17:12 nixos sshd[3402]: Received disconnect from 192.168.190.1 port 31780:11: disconnected by user
Mar 03 18:17:12 nixos sshd[3402]: Disconnected from user guest 192.168.190.1 port 31780
Mar 03 18:17:12 nixos sshd[3292]: pam_unix(sshd:session): session closed for user guest
Mar 03 18:17:12 nixos systemd[1]: session-3.scope: Killing process 3292 (sshd) with signal SIGTERM.
Mar 03 18:17:12 nixos systemd[1]: session-3.scope: Killing process 3603 (screen) with signal SIGTERM.
Mar 03 18:17:12 nixos systemd[1]: session-3.scope: Killing process 3604 (bash) with signal SIGTERM.
Mar 03 18:17:12 nixos systemd[1]: session-3.scope: Killing process 3638 (top) with signal SIGTERM.
Mar 03 18:17:12 nixos systemd[1]: Stopping Session 3 of user guest.
Mar 03 18:17:12 nixos systemd[1]: Stopped Session 3 of user guest.
Mar 03 18:17:12 nixos systemd-logind[1149]: Removed session 3.
Mar 03 18:17:12 nixos systemd[1]: Stopping User Manager for UID 1000...
Mar 03 18:17:12 nixos systemd[3397]: Stopped target Default.
Mar 03 18:17:12 nixos systemd[3397]: Stopping SSH Agent...
Mar 03 18:17:12 nixos systemd[3397]: Stopped SSH Agent.
Mar 03 18:17:12 nixos systemd[3397]: Stopped target Basic System.
Mar 03 18:17:12 nixos systemd[3397]: Stopped target Sockets.
Mar 03 18:17:12 nixos systemd[3397]: Stopped target Paths.
Mar 03 18:17:12 nixos systemd[3397]: Reached target Shutdown.
Mar 03 18:17:12 nixos systemd[3397]: Starting Exit the Session...
Mar 03 18:17:12 nixos systemd[3397]: Stopped target Timers.
Mar 03 18:17:12 nixos systemd[3397]: Received SIGRTMIN+24 from PID 3758 (/nix/store/cb3s).
Mar 03 18:17:12 nixos systemd[1]: user@1000.service: Killing process 3758 (/nix/store/cb3s) with signal SIGKILL.
Mar 03 18:17:12 nixos systemd[1]: Stopped User Manager for UID 1000.
Mar 03 18:17:12 nixos systemd[1]: Removed slice User Slice of guest.
```

```
Password:
Last login: Sat Mar  3 18:17:01 2018 from 192.168.190.1

[guest@nixos:~]$ screen -r
There is no screen to be resumed.

[guest@nixos:~]$ ps aux | grep top
guest      6716  0.0  0.0 120772  1460 pts/2    S+   18:19   0:00 grep top
```
