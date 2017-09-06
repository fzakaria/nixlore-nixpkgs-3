From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling networking.networkmanager introduces 5s pause during boot
Date: Wed, 06 Sep 2017 15:18:23 +0000
Message-ID: <28987.c327517504@nixpkgs.nixlore.dev>
In-Reply-To: <28987@nixpkgs.nixlore.dev>
References: <28987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28987#issuecomment-327517504
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, disabling nscd clears the issue. Managed to get a trace of nscd and it looks like @dezgeg is right in that dbus and nscd deadlock for 5 seconds because of nss-systemd and a non-existent user. The rough sequence of events seems to be:

- dbus starts up and sees "pulse" user in its configuration files
- dbus tries to get information about the user and reaches out to nscd
- the user doesn't exist on the system so the lookup eventually falls back to nss-systemd
- nss-systemd tries to lookup the dynamic user over dbus which hasn't fully started yet and is waiting for nscd

Excerpted from nscd trace:
```
[pid   575] 14:14:33.950871 read(14, "\2\0\0\0\0\0\0\0\6\0\0\0", 12) = 12
[pid   575] 14:14:33.950882 read(14, "pulse\0", 6) = 6
[pid   575] 14:14:33.950895 open("/etc/passwd", O_RDONLY|O_CLOEXEC) = 15

...

[pid   575] 14:14:33.951079 open("/sys/fs/kdbus/0-system/bus", O_RDWR|O_NOCTTY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid   575] 14:14:33.951096 socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC|SOCK_NONBLOCK, 0) = 15
[pid   575] 14:14:33.951110 getsockopt(15, SOL_SOCKET, SO_RCVBUF, [212992], [4]) = 0
[pid   575] 14:14:33.951122 setsockopt(15, SOL_SOCKET, SO_RCVBUFFORCE, [8388608], 4) = -1 EPERM (Operation not permitted)
[pid   575] 14:14:33.951133 setsockopt(15, SOL_SOCKET, SO_RCVBUF, [8388608], 4) = 0
[pid   575] 14:14:33.951143 getsockopt(15, SOL_SOCKET, SO_SNDBUF, [212992], [4]) = 0
[pid   575] 14:14:33.951153 setsockopt(15, SOL_SOCKET, SO_SNDBUFFORCE, [8388608], 4) = -1 EPERM (Operation not permitted)
[pid   575] 14:14:33.951163 setsockopt(15, SOL_SOCKET, SO_SNDBUF, [8388608], 4) = 0
[pid   575] 14:14:33.951173 connect(15, {sa_family=AF_UNIX, sun_path="/var/run/dbus/system_bus_socket"}, 33) = 0
[pid   575] 14:14:33.951189 getsockopt(15, SOL_SOCKET, SO_PEERCRED, {pid=1, uid=0, gid=0}, [12]) = 0
[pid   575] 14:14:33.951205 fstat(15, {st_dev=makedev(0, 8), st_ino=12855, st_mode=S_IFSOCK|0777, st_nlink=1, st_uid=499, st_gid=65534, st_blksize=4096, st_blocks=0, st_size=0, st_atime=0, st_atime_nsec=0, st_m
time=0, st_mtime_nsec=0, st_ctime=0, st_ctime_nsec=0}) = 0
[pid   575] 14:14:33.951218 getsockopt(15, SOL_SOCKET, SO_ACCEPTCONN, [0], [4]) = 0
[pid   575] 14:14:33.951228 getsockname(15, {sa_family=AF_UNIX}, [128->2]) = 0
[pid   575] 14:14:33.951239 geteuid()   = 499
[pid   575] 14:14:33.951249 sendmsg(15, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\0AUTH EXTERNAL ", iov_len=15}, {iov_base="343939", iov_len=6}, {iov_base="\r\nNEGOTIATE_UNIX_FD\r\nBEGIN\r\n", iov_len
=28}], msg_iovlen=3, msg_controllen=0, msg_flags=0}, MSG_DONTWAIT|MSG_NOSIGNAL) = 49

....

[pid   575] 14:14:33.951390 ppoll([{fd=15, events=POLLIN}], 1, {tv_sec=24, tv_nsec=999814000}, NULL, 8 <unfinished ...>                                                                                          
[pid   575] 14:14:38.973394 <... ppoll resumed> ) = 1 ([{fd=15, revents=POLLIN}], left {tv_sec=19, tv_nsec=977822165})                                                                                           
[pid   575] 14:14:38.973407 getpid()    = 558                                                                                                                                                                    
[pid   575] 14:14:38.973418 recvmsg(15, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="OK 1795af28e45ada84bca0560059b002ce\r\nAGREE_UNIX_FD\r\n", iov_len=256}], msg_iovlen=1, msg_controllen=0, msg_flags=MSG_CMSG_CLOEXEC}, MSG_DONTWAIT|MSG_NOSIGNAL|MSG_CMSG_CLOEXEC) = 52

...

[pid   575] 14:14:38.974607 sendmsg(15, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="l\1\0\1\n\0\0\0\2\0\0\0\247\0\0\0\1\1o\0\31\0\0\0/org/freedesktop/systemd1\0\0\0\0\0\0\0\3\1s\0\27\0\0\0LookupDynamicUserByName\0\2\1s\0 \0\0\0org.freedesktop.systemd1.Manager\0\0\0\0\0\0\0\0\6\1s\0\30\0\0\0org.freedesktop.systemd1\0\0\0\0\0\0\0\0\10\1g\0\1s\0\0", iov_len=184}, {iov_base="\5\0\0\0pulse\0", iov_len=10}], msg_iovlen=2, msg_controllen=0, msg_flags=0}, MSG_DONTWAIT|MSG_NOSIGNAL) = 194
```
