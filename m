From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tor-browser: startup failure when running under KDM
Date: Tue, 08 Nov 2016 01:18:35 +0000
Message-ID: <20157.c259016524@nixpkgs.nixlore.dev>
In-Reply-To: <20157@nixpkgs.nixlore.dev>
References: <20157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20157#issuecomment-259016524
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the tail of the systrace

```
socket(AF_UNIX, SOCK_STREAM|SOCK_CLOEXEC, 0) = 4
connect(4, {sa_family=AF_UNIX, sun_path=@"/tmp/.X11-unix/X0"}, 20) = 0
getpeername(4, {sa_family=AF_UNIX, sun_path=@"/tmp/.X11-unix/X0"}, [124->20]) = 0
uname({sysname="Linux", nodename="nitox", ...}) = 0
access("/home/herwig/.torbrowser4/.Xauthority", R_OK) = -1 ENOENT (No such file or directory)
fcntl(4, F_GETFL)                       = 0x2 (flags O_RDWR)
fcntl(4, F_SETFL, O_RDWR|O_NONBLOCK)    = 0
fcntl(4, F_SETFD, FD_CLOEXEC)           = 0
poll([{fd=4, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=4, revents=POLLOUT}])
writev(4, [{iov_base="l\0\v\0\0\0\0\0\0\0\0\0", iov_len=12}, {iov_base="", iov_len=0}], 2) = 12
recvfrom(4, 0x7ffff6968380, 8, 0, NULL, NULL) = -1 EAGAIN (Resource temporarily unavailable)
poll([{fd=4, events=POLLIN}], 1, -1)    = 1 ([{fd=4, revents=POLLIN|POLLHUP}])
recvfrom(4, "\0\26\v\0\0\0\6\0", 8, 0, NULL, NULL) = 8
recvfrom(4, "No protocol specified\n\0\0", 24, 0, NULL, NULL) = 24
write(2, "No protocol specified\n", 22No protocol specified
) = 22
shutdown(4, SHUT_RDWR)                  = 0
close(4)                                = 0
write(2, "Error: cannot open display: :0.0"..., 33Error: cannot open display: :0.0
) = 33
exit_group(1)                           = ?
+++ exited with 1 +++
```

Looks like X server doesn't like what tor-browser is sending in the `writev(4 ..` and responds with that error message. Let me check on other desktops ...
