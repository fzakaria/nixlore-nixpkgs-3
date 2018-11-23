From: "vmandela" <vmandela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssh to nixos guest running in vmware fails on master
Date: Fri, 23 Nov 2018 08:15:32 +0000
Message-ID: <50943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50943
X-GitHub-Login: vmandela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I am running nixos in a vmware guest on Windows 10.

SSH to the guest fails after building nixos from the master branch on nixpkgs.

~~~
bcf736b325cb (main/master, main/HEAD) python: pyjwt: fix build
~~~

OpenSSH version is 7.9p1

The same works if I use the 18.09 branch.

~~~
636b2b2da96c (main/release-18.09) linuxPackages.{spl,zfs}: 0.7.11 -> 0.7.12
~~~

OpenSSH version is 7.7p1

SSH logs do not provide any useful information.

Settting IPQoS ssh option on client as suggested some other tickets does not help in this case.

### Steps to reproduce

1. Run NixOS in vmware guest. Use NAT for networking.
2. Use Nixpkgs from the master for nixos-rebuild instead of a channel.
3. Try to SSH to guest.

## SSH log from the server in the fail case

~~~
sshd[19543]: debug2: fd 4 setting O_NONBLOCK
sshd[19543]: debug2: fd 7 setting O_NONBLOCK
sshd[19543]: debug1: server_init_dispatch
sshd[19543]: debug1: server_input_channel_open: ctype session rchan 1 win 1048576 max 16384
sshd[19543]: debug1: input_session_request
sshd[19543]: debug1: channel 0: new [server-session]
sshd[19543]: debug2: session_new: allocate (allocated 0 max 10)
sshd[19543]: debug1: session_new: session 0
sshd[19543]: debug1: session_open: channel 0
sshd[19543]: debug1: session_open: session 0: link with channel 0
sshd[19543]: debug1: server_input_channel_open: confirm session
sshd[19543]: debug1: server_input_channel_req: channel 0 request pty-req reply 1
sshd[19543]: debug1: session_by_channel: session 0 channel 0
sshd[19543]: debug1: session_input_channel_req: session 0 req pty-req
sshd[19543]: debug1: Allocating pty.
sshd[19541]: debug2: session_new: allocate (allocated 0 max 10)
sshd[19541]: debug1: session_new: session 0
sshd[19543]: debug1: session_pty_req: session 0 alloc /dev/pts/0
sshd[19543]: debug1: server_input_channel_req: channel 0 request env reply 0
sshd[19543]: debug1: session_by_channel: session 0 channel 0
sshd[19543]: debug1: session_input_channel_req: session 0 req env
sshd[19543]: debug2: Ignoring env request LANG: disallowed name
sshd[19543]: debug1: server_input_channel_req: channel 0 request env reply 0
sshd[19543]: debug1: session_by_channel: session 0 channel 0
sshd[19543]: debug1: session_input_channel_req: session 0 req env
sshd[19543]: debug2: Ignoring env request LC_ALL: disallowed name
sshd[19543]: debug1: server_input_channel_req: channel 0 request shell reply 1
sshd[19543]: debug1: session_by_channel: session 0 channel 0
sshd[19543]: debug1: session_input_channel_req: session 0 req shell
sshd[19543]: Starting session: shell on pts/0 for vmandela from 192.168.1.8 port 40874 id 0
sshd[19543]: debug2: fd 3 setting TCP_NODELAY
sshd[19543]: debug2: channel 0: rfd 11 isatty
sshd[19543]: debug2: fd 11 setting O_NONBLOCK
sshd[19544]: debug1: Setting controlling tty using TIOCSCTTY.
sshd[19543]: Read error from remote host 192.168.1.8 port 40874: Connection reset by peer
sshd[19543]: debug1: do_cleanup
sshd[19541]: debug1: do_cleanup
sshd[19541]: debug1: PAM: cleanup
sshd[19541]: debug1: PAM: closing session
sshd[19541]: pam_unix(sshd:session): session closed for user vmandela
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50943
