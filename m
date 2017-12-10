From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-container terminate doesn't terminate systemd in container, container hangs
Date: Sun, 10 Dec 2017 23:17:58 +0000
Message-ID: <32551.c350590053@nixpkgs.nixlore.dev>
In-Reply-To: <32551@nixpkgs.nixlore.dev>
References: <32551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32551#issuecomment-350590053
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I further found that when I run `kill -RTMIN+4 $PID_OF_SYSTEMD_IN_CONTAINER` directly myself, the container shuts down perfectly fine.

But when I first `nixos-continer destroy` it, and then send the `systemd` in it a `kill -RTMIN+4`, it doesn't shut down as expected.

So `nixos-container destroy` myst be doing something that puts systemd in a state where it no longer cares about the `RTMIN+4` signal.

This is the `strace -ftt` of that systemd process inside the container when it's hung (the blank space is when I sent the signal that it ignores):

```
1512947647.362697 epoll_wait(4, 


[{EPOLLIN, {u32=2536246592, u64=94066614996288}}], 10, -1) = 1
1512947660.802490 clock_gettime(CLOCK_BOOTTIME, {tv_sec=181618, tv_nsec=995880215}) = 0
1512947660.802631 getpid()              = 1
1512947660.802754 read(5, "&\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0"..., 128) = 128
1512947660.802914 sendmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="PRIORITY=6\nSYSLOG_FACILITY=3\nCOD"..., iov_len=126}, {iov_base="MESSAGE=", iov_len=8}, {iov_base="Received SIGRTMIN+4.", iov_len=20}, {iov_base="\n", iov_len=1}], msg_iovlen=4, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 155
1512947660.803170 open("/run/systemd/transient/poweroff.target", O_RDONLY|O_NOCTTY|O_NOFOLLOW|O_CLOEXEC) = -1 ENOENT (No such file or directory)
1512947660.803323 open("/etc/systemd/system/poweroff.target", O_RDONLY|O_NOCTTY|O_NOFOLLOW|O_CLOEXEC) = -1 ENOENT (No such file or directory)
1512947660.803400 open("/run/systemd/system/poweroff.target", O_RDONLY|O_NOCTTY|O_NOFOLLOW|O_CLOEXEC) = -1 ENOENT (No such file or directory)
1512947660.803465 open("/run/systemd/generator/poweroff.target", O_RDONLY|O_NOCTTY|O_NOFOLLOW|O_CLOEXEC) = -1 ENOENT (No such file or directory)
1512947660.803553 sendmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="PRIORITY=3\nSYSLOG_FACILITY=3\nCOD"..., iov_len=130}, {iov_base="MESSAGE=", iov_len=8}, {iov_base="Failed to enqueue poweroff.targe"..., iov_len=70}, {iov_base="\n", iov_len=1}], msg_iovlen=4, msg_controllen=0, msg_flags=0}, MSG_NOSIGNAL) = 209
1512947660.803645 read(5, 0x7ffc92161770, 128) = -1 EAGAIN (Resource temporarily unavailable)
1512947660.803743 getpid()              = 1
1512947660.803804 getpid()              = 1
1512947660.803866 getpid()              = 1
1512947660.803944 epoll_wait(4, 
```
