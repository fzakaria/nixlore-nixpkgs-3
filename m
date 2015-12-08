From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostname is broken
Date: Tue, 08 Dec 2015 17:37:49 +0000
Message-ID: <1248.c162956042@nixpkgs.nixlore.dev>
In-Reply-To: <1248@nixpkgs.nixlore.dev>
References: <1248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1248#issuecomment-162956042
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But even without `nscd`, `hostname` should fall back onto `/etc/hosts`.

I am actually not running `nscd`, so I just tried `strace hostname -s`.
It finds my hostname through /etc/hosts without any issues, it particularly does not take 15+ seconds.
It does, however, try to DNS resolve before going to `/etc/hosts`, so a slow DNS resolution may be the issue here.

A simple `strace hostname` ends up looking at `uname` without ever accessing the outside world.

```
[...]
connect(3, {sa_family=AF_INET, sin_port=htons(53), sin_addr=inet_addr("8.8.8.8")}, 16) = 0
poll([{fd=3, events=POLLOUT}], 1, 0)    = 1 ([{fd=3, revents=POLLOUT}])
sendto(3, "/p\1\0\0\1\0\0\0\0\0\0\5nixie\tgermadian\3com"..., 37, MSG_NOSIGNAL, NULL, 0) = 37
poll([{fd=3, events=POLLIN}], 1, 5000)  = 1 ([{fd=3, revents=POLLIN}])
ioctl(3, FIONREAD, [106])               = 0
recvfrom(3, "/p\201\203\0\1\0\0\0\1\0\0\5nixie\tgermadian\3com"..., 1024, 0, {sa_family=AF_INET, sin_port=htons(53), sin_addr=inet_addr("8.8.8.8")}, [16]) = 106
close(3)
[...]
open("/run/opengl-driver/lib/libnss_myhostname.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libnss_myhostname.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/run/opengl-driver/lib/libnss_mymachines.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/npfsi1d9ka8zwnxzn3sr08hbwvpapyk7-glibc-2.21/lib/libnss_mymachines.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/etc/hosts", O_RDONLY|O_CLOEXEC)  = 3
fstat(3, {st_mode=S_IFREG|0444, st_size=52, ...}) = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f79242ec000
read(3, "127.0.0.1 localhost\n::1 localhos"..., 4096) = 52
close(3)                                = 0
munmap(0x7f79242ec000, 4096)            = 0
fstat(1, {st_mode=S_IFCHR|0620, st_rdev=makedev(136, 1), ...}) = 0
mmap(NULL, 4096, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f79242ec000
write(1, "nixie\n", 6nixie
)                  = 6
exit_group(0)                           = ?
+++ exited with 0 +++
```

I don't think there is really anything wrong here.
I do find it curious that `hostname -s` seeks out my DNS server before going to `/etc/hosts`, I had expected it to be the other way around.
