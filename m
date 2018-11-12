From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DynamicUser is broken
Date: Mon, 12 Nov 2018 17:35:16 +0000
Message-ID: <50273.c437966714@nixpkgs.nixlore.dev>
In-Reply-To: <50273@nixpkgs.nixlore.dev>
References: <50273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50273#issuecomment-437966714
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay so it actually does seem to load the libraries, after suggestion from @dezgeg 

```
[arian@t430s:~]$ sudo strace -E LD_LIBRARY_PATH=/nix/store/pb1vvbzzm0q9axbcbv9989mbz10f881z-systemd-239/lib  nscd -d 2>&1 | grep nss
openat(AT_FDCWD, "/etc/nsswitch.conf", O_RDONLY|O_CLOEXEC) = 4
openat(AT_FDCWD, "/nix/store/pb1vvbzzm0q9axbcbv9989mbz10f881z-systemd-239/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = 4
openat(AT_FDCWD, "/nix/store/pb1vvbzzm0q9axbcbv9989mbz10f881z-systemd-239/lib/libnss_mymachines.so.2", O_RDONLY|O_CLOEXEC) = 4
openat(AT_FDCWD, "/nix/store/pb1vvbzzm0q9axbcbv9989mbz10f881z-systemd-239/lib/libnss_systemd.so.2", O_RDONLY|O_CLOEXEC) = 4
openat(AT_FDCWD, "/nix/store/pb1vvbzzm0q9axbcbv9989mbz10f881z-systemd-239/lib/libnss_dns.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fg4yq8i8wd08xg3fy58l6q73cjy8hjr2-glibc-2.27/lib/libnss_dns.so.2", O_RDONLY|O_CLOEXEC) = 4
openat(AT_FDCWD, "/nix/store/pb1vvbzzm0q9axbcbv9989mbz10f881z-systemd-239/lib/libnss_myhostname.so.2", O_RDONLY|O_CLOEXEC) = 4
```

Then why  is `DynamicUser` not working?
