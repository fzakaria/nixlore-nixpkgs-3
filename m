From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container terminate doesn't terminate systemd in container, container hangs
Date: Sun, 10 Dec 2017 23:27:02 +0000
Message-ID: <32551.c350590656@nixpkgs.nixlore.dev>
In-Reply-To: <32551@nixpkgs.nixlore.dev>
References: <32551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32551#issuecomment-350590656
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I haven't said that yet: `machinectl terminate` immediately shuts down the machine correctly. It's likely something in `nixos-container destroy` that's not doing the right thing.

I've re-run the strace with `-s 3000` to get more output:

```
1512948159.715451 epoll_wait(4, 


[{EPOLLIN, {u32=1576541504, u64=94009820716352}}], 10, -1) = 1
1512948162.570648 clock_gettime(CLOCK_BOOTTIME, {tv_sec=182120, tv_nsec=764014164}) = 0
1512948162.570745 getpid()              = 1
1512948162.570826 read(5, "&\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0", 128) = 128
1512948162.570862 sendmsg(12, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="PRIORITY=6\nSYSLOG_FACILITY=3\nCODE_FILE=src/basic/log.c\nCODE_LINE=1151\nCODE_FUNC=log_received_signal\nSYSLOG_IDENTIFIER=systemd\n", iov_len=126}, {iov_base="MESSAGE=", iov_len=8}, {iov_base="Received SIGRTMIN+4.", iov_len=20}, {iov_base="\n", iov_len=1}], msg_iovlen=4, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 155
1512948162.570909 open("/run/systemd/transient/poweroff.target", O_RDONLY|O_NOCTTY|O_NOFOLLOW|O_CLOEXEC) = -1 ENOENT (No such file or directory)
1512948162.570937 open("/etc/systemd/system/poweroff.target", O_RDONLY|O_NOCTTY|O_NOFOLLOW|O_CLOEXEC) = -1 ENOENT (No such file or directory)
1512948162.570955 open("/run/systemd/system/poweroff.target", O_RDONLY|O_NOCTTY|O_NOFOLLOW|O_CLOEXEC) = -1 ENOENT (No such file or directory)
1512948162.570973 open("/run/systemd/generator/poweroff.target", O_RDONLY|O_NOCTTY|O_NOFOLLOW|O_CLOEXEC) = -1 ENOENT (No such file or directory)
1512948162.570998 sendmsg(12, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="PRIORITY=3\nSYSLOG_FACILITY=3\nCODE_FILE=src/core/manager.c\nCODE_LINE=1933\nCODE_FUNC=manager_start_target\nSYSLOG_IDENTIFIER=systemd\n", iov_len=130}, {iov_base="MESSAGE=", iov_len=8}, {iov_base="Failed to enqueue poweroff.target job: Unit poweroff.target not found.", iov_len=70}, {iov_base="\n", iov_len=1}], msg_iovlen=4, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 209
1512948162.571022 read(5, 0x7ffe1f81f740, 128) = -1 EAGAIN (Resource temporarily unavailable)
1512948162.571047 getpid()              = 1
1512948162.571061 getpid()              = 1
1512948162.571073 getpid()              = 1
1512948162.571084 epoll_wait(4, 
```

This seems to reveal the error: `Failed to enqueue poweroff.target job: Unit poweroff.target not found.`

For those not familiar with [systemd signals](https://www.freedesktop.org/software/systemd/man/systemd.html): `SIGRTMIN+4`, which nixos-containers is [sending](https://github.com/NixOS/nixpkgs/blob/307064ceb512d700a2979b7850082036969cb0ae/nixos/modules/virtualisation/containers.nix#L276), triggers the `poweroff.target`.

But it seems like this target file does not exist in my container at the 4 locations it's trying to find it at, so probably systemd just does nothing when it can't find that file.
