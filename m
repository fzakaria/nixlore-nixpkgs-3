From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geekbench5 don't find compute devices
Date: Thu, 28 May 2020 19:10:32 +0000
Message-ID: <87990.c635540959@nixpkgs.nixlore.dev>
In-Reply-To: <87990@nixpkgs.nixlore.dev>
References: <87990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87990#issuecomment-635540959
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be too easy... further debugging.

```
strace -f geekbench5 --compute-list
...
[pid  2053] openat(AT_FDCWD, "/nix/store/244yvw8fnxdv6zfkq2c6jqmw35jg6ib7-gcc-9.3.0-lib/lib/libcuda.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  2053] openat(AT_FDCWD, "/nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libcuda.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  2053] openat(AT_FDCWD, "/nix/store/244yvw8fnxdv6zfkq2c6jqmw35jg6ib7-gcc-9.3.0-lib/lib/libOpenCL.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  2053] openat(AT_FDCWD, "/nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libOpenCL.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  2053] openat(AT_FDCWD, "/nix/store/244yvw8fnxdv6zfkq2c6jqmw35jg6ib7-gcc-9.3.0-lib/lib/libOpenCL.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  2053] openat(AT_FDCWD, "/nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libOpenCL.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  2053] openat(AT_FDCWD, "/nix/store/244yvw8fnxdv6zfkq2c6jqmw35jg6ib7-gcc-9.3.0-lib/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  2053] openat(AT_FDCWD, "/nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libvulkan.so.1", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  2053] openat(AT_FDCWD, "/nix/store/244yvw8fnxdv6zfkq2c6jqmw35jg6ib7-gcc-9.3.0-lib/lib/libvulkan.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid  2053] openat(AT_FDCWD, "/nix/store/nwsn18fysga1n5s0bj4jp4wfwvlbx8b1-glibc-2.30/lib/libvulkan.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

So we need `libcuda.so`, `libOpenCL.so`, `libOpenCL.so.1`, `libvulkan.so` and `vulkan.so.1` in the PATH.

I figured it out!

```
lrwxrwxrwx 1 nixbld nixbld   75 May 28 19:07 libOpenCL.so -> /nix/store/lhkz2r1q657qf12xaad7bwr1nfa75i7r-ocl-icd-2.2.10/lib/libOpenCL.so
lrwxrwxrwx 1 nixbld nixbld   77 May 28 19:07 libOpenCL.so.1 -> /nix/store/lhkz2r1q657qf12xaad7bwr1nfa75i7r-ocl-icd-2.2.10/lib/libOpenCL.so.1
lrwxrwxrwx 1 nixbld nixbld   83 May 28 19:07 libcuda.so -> /nix/store/pcf2yakgq3wj1y6dblp2sn4wzrrbgv0l-nvidia-x11-440.82-5.4.43/lib/libcuda.so
lrwxrwxrwx 1 nixbld nixbld   84 May 28 19:07 libvulkan.so -> /nix/store/6lb7zpf1hlg556j2rr7rrhm9iv5smsc0-vulkan-loader-1.2.131.2/lib/libvulkan.so
lrwxrwxrwx 1 nixbld nixbld   86 May 28 19:07 libvulkan.so.1 -> /nix/store/6lb7zpf1hlg556j2rr7rrhm9iv5smsc0-vulkan-loader-1.2.131.2/lib/libvulkan.so.1
```

```
[davidak@gaming:~/code/nixpkgs]$ geekbench5 --compute-list
...
OpenCL
0 0 AMD Radeon (TM) RX 480 Graphics (POLARIS10, DRM 3.36.0, 5.6.13, LLVM 9.0.1)
Vulkan
0 0 AMD RADV POLARIS10 (LLVM 9.0.1)
```
