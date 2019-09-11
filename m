From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Wed, 11 Sep 2019 12:29:23 +0000
Message-ID: <66601.c530358131@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-530358131
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working `glmark2` strace from prime sync
```
write(1, "[build] use-vbo=false:", 22[build] use-vbo=false:)  = 22
recvmsg(3, {msg_namelen=0}, 0)          = -1 EAGAIN (Resource temporarily unavailable)
recvmsg(3, {msg_namelen=0}, 0)          = -1 EAGAIN (Resource temporarily unavailable)
lseek(11, 2048, SEEK_SET)               = 2048
read(11, "Xt'\22\347\242\n\r@\360\346i9\310\300\36\346a\221\303\24,\370\316\344\n\340D2j\357\362"..., 512) = 512
lseek(11, 2560, SEEK_SET)               = 2560
read(11, "\261\236\223\327$5\275r\353\354\274\254\273\10D~Ql\351\204\234\241o\341z\306\345(G\363\242L"..., 512) = 323
lseek(11, 1536, SEEK_SET)               = 1536
read(11, "\234r\376\322i\354\345e\235\241F\230\367\325\236\260\204\270\265\240\240\v\257\2527[Z7p\267?\247"..., 512) = 512
read(11, "Xt'\22\347\242\n\r@\360\346i9\310\300\36\346a\221\303\24,\370\316\344\n\340D2j\357\362"..., 512) = 512
getpid()                                = 3837
getpid()                                = 3837
getpid()                                = 3837
getpid()                                = 3837
getpid()                                = 3837
getpid()                                = 3837
sched_yield()                           = 0
sched_yield()                           = 0
ioctl(4, _IOC(_IOC_READ|_IOC_WRITE, 0x46, 0x34, 0x1c), 0x7fffbd357c60) = 0
ioctl(4, _IOC(_IOC_READ|_IOC_WRITE, 0x46, 0x57, 0x38), 0x7fffbd357c30) = 0
sched_yield()                           = 0
sched_yield()                           = 0
sched_yield()                           = 0
poll([{fd=3, events=POLLIN|POLLOUT}], 1, -1) = 1 ([{fd=3, revents=POLLOUT}])
writev(3, [{iov_base="\233\26\4\0\0\0 \1\227\220\357\276\1\0\0\0", iov_len=16}, {iov_base=NULL, iov_len=0}, {iov_base="", iov_len=0}], 3) = 16
poll([{fd=3, events=POLLIN}], 1, -1)    = 1 ([{fd=3, revents=POLLIN}])
recvmsg(3, {msg_name=NULL, msg_namelen=0, msg_iov=[{iov_base="\1\0E\0\0\0\0\0\0\0\0\0\0\0\0\0000^^\1\0\0\0\0p\277\206\1\0\0\0\0", iov_len=4096}], msg_iovlen=1, msg_controllen=0, msg_flags=0}, 0) = 32
sched_yield()                           = 0
```
