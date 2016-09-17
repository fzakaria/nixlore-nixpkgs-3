From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: write our hostname to /etc/hosts
Date: Sat, 17 Sep 2016 18:54:11 +0000
Message-ID: <18183.c247797409@nixpkgs.nixlore.dev>
In-Reply-To: <18183@nixpkgs.nixlore.dev>
References: <18183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18183#issuecomment-247797409
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least in the NSCD-disabled case the relevant NSS modules definitely don't get loaded, as glibc doesn't know where to look:

```
[root@jetson-3:~]# strace -f getent hosts $(hostname) 2>&1 | grep nss_
open("/nix/store/ncm44m05zfvj5656xgngc4im1x25iwif-glibc-2.24/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = 3
open("/nix/store/ncm44m05zfvj5656xgngc4im1x25iwif-glibc-2.24/lib/libnss_dns.so.2", O_RDONLY|O_CLOEXEC) = 3
open("/nix/store/ncm44m05zfvj5656xgngc4im1x25iwif-glibc-2.24/lib/libnss_myhostname.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/ncm44m05zfvj5656xgngc4im1x25iwif-glibc-2.24/lib/libnss_mymachines.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

I wonder if we should patch glibc to search for NSS modules from an impure location (e.g. `/run/nss-modules`) managed by a NixOS service (just like we do OpenGL drivers). As I understand it, that would be required anyway to support SSSD as many places on the net recommend not combining SSSD with NSCD.
