From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS lacks linux modules.builtin file
Date: Mon, 10 Oct 2016 20:38:48 +0000
Message-ID: <19426.c252739611@nixpkgs.nixlore.dev>
In-Reply-To: <19426@nixpkgs.nixlore.dev>
References: <19426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19426#issuecomment-252739611
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra:

```
$ ls -l /run/current-system/kernel-modules/lib/modules/4.4.23
total 4528
dr-xr-xr-x 2 root root    4096 jan.   1  1970 extra
lrwxrwxrwx 1 root root      82 jan.   1  1970 kernel -> /nix/store/x58d7k8lczvh4qsqaj4jky1hzpc788b4-linux-4.4.23/lib/modules/4.4.23/kernel
-r--r--r-- 1 root root 1043880 jan.   1  1970 modules.alias
-r--r--r-- 1 root root 1032077 jan.   1  1970 modules.alias.bin
-r--r--r-- 1 root root       0 jan.   1  1970 modules.builtin.bin
-r--r--r-- 1 root root  583337 jan.   1  1970 modules.dep
-r--r--r-- 1 root root  777714 jan.   1  1970 modules.dep.bin
-r--r--r-- 1 root root     424 jan.   1  1970 modules.devname
-r--r--r-- 1 root root     176 jan.   1  1970 modules.softdep
-r--r--r-- 1 root root  528268 jan.   1  1970 modules.symbols
-r--r--r-- 1 root root  650964 jan.   1  1970 modules.symbols.bin
```

And

```
$ ls -l /run/current-system/kernel-modules
lrwxrwxrwx 1 root root 58 jan.   1  1970 /run/current-system/kernel-modules -> /nix/store/v7xr0n8kpb1idsdfssf2yz6frhjbyqkv-kernel-modules
```
