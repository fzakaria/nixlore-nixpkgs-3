From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd: disable by default
Date: Sun, 11 Nov 2018 06:59:18 +0000
Message-ID: <50042.c437648266@nixpkgs.nixlore.dev>
In-Reply-To: <50042@nixpkgs.nixlore.dev>
References: <50042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50042#issuecomment-437648266
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running with `services.nscd.enable = false;` because nscd bypasses network namespaces. (I have `nameserver 127.0.0.1` in `/etc/resolv.conf` and want each network namespace to use its own instance of a DNS server, but with `nscd` name resolution is done in the namespace where `nscd` is running.)

> It's essential on NixOS to ensure that NSS modules work properly (including for 32-bit programs on 64-bit NixOS).

NSS modules seem to work properly without nscd:
```
$ python -m SimpleHTTPServer &
Serving HTTP on 0.0.0.0 port 8000 ...

$ strace -e '!rt_sigaction' -f curl -I http://lh:8000/

[pid 28117] connect(3, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = -1 ENOENT (No such file or directory)
[pid 28117] openat(AT_FDCWD, "/etc/nsswitch.conf", O_RDONLY|O_CLOEXEC) = 3
[pid 28117] openat(AT_FDCWD, "/nix/store/g2yk54hifqlsjiha3szr4q3ccmdzyrdv-glibc-2.27/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = 3
[pid 28117] openat(AT_FDCWD, "/etc/hosts", O_RDONLY|O_CLOEXEC) = 3

HTTP/1.0 200 OK

$ strace -e '!rt_sigaction' -f $(nix-build '<nixpkgs>' --no-out-link -A pkgsi686Linux.curl)/bin/curl -I http://lh:8000/

[pid  1887] connect(3, {sa_family=AF_UNIX, sun_path="/var/run/nscd/socket"}, 110) = -1 ENOENT (No such file or directory)
[pid  1887] openat(AT_FDCWD, "/etc/nsswitch.conf", O_RDONLY|O_CLOEXEC) = 3
[pid  1887] openat(AT_FDCWD, "/nix/store/7y10kn6791h88vmykdrddb178pjid5bv-glibc-2.27/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = 3
[pid  1887] openat(AT_FDCWD, "/etc/hosts", O_RDONLY|O_CLOEXEC) = 3

HTTP/1.0 200 OK
```
where `lh` is defined in `/etc/hosts`; it is not resolvable by DNS:
```
$ host lh
Host lh not found: 3(NXDOMAIN)

$ grep lh /etc/hosts
127.0.0.1 lh
```
If I replace `hosts: files dns` with `hosts: dns` in `/etc/nsswitch.conf`, curl fails:
```
$ curl http://lh:8000/ -I
curl: (6) Could not resolve host: lh
```
