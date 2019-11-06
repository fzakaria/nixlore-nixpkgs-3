From: "JacekDanecki" <JacekDanecki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: intel-compute-runtime: can't find libstdc++.so.6
Date: Wed, 06 Nov 2019 15:11:37 +0000
Message-ID: <72898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72898
X-GitHub-Login: JacekDanecki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I've installed intel-compute-runtime but clinfo nor opencl-info can't find any opencl platform. I've found both applications are looking for icd files in /run/opengl-driver/etc/OpenCL/vendors directory, but /run/opengl-driver directory is empty, so I've created link
```
ln -s /nix/store/sx0m6kqj8j7vkpw4vhy4bb02d7r5jnmc-intel-compute-runtime-19.34.13959/etc/ /run/opengl-driver/etc
```
Now opencl-info started to work, but clinfo still couldn't find any opencl platform.  In strace log I've found libstdc++.so.6 library can't be opened.
```
openat(AT_FDCWD, "/nix/store/nx4x0nmr6mdfx47i5anpqiq9kaq4339n-intel-gmmlib-19.3.2/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/lbh8acqx1j23dkmrdh84f9zn359lw6mh-intel-graphics-compiler-1.0.10/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/n1hpvcp70z4bxfr57vgxkpj6mwhp9b5d-libva-2.5.0/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libstdc++.so.6", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```
I've checked ldd command on libigdrcl.so library, and it confirmed problem with missing libstdc++.so.6
```
find /nix/store/ -name libigdrcl.so
/nix/store/sx0m6kqj8j7vkpw4vhy4bb02d7r5jnmc-intel-compute-runtime-19.34.13959/lib/intel-opencl/libigdrcl.so
ldd /nix/store/sx0m6kqj8j7vkpw4vhy4bb02d7r5jnmc-intel-compute-runtime-19.34.13959/lib/intel-opencl/libigdrcl.so
        linux-vdso.so.1 (0x00007ffdcfab4000)
        libdl.so.2 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libdl.so.2 (0x00007f4a9f344000)
        libpthread.so.0 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libpthread.so.0 (0x00007f4a9f323000)
        libstdc++.so.6 => not found
        libm.so.6 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libm.so.6 (0x00007f4a9f18d000)
        libgcc_s.so.1 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libgcc_s.so.1 (0x00007f4a9ef77000)
        libc.so.6 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libc.so.6 (0x00007f4a9edbf000)
        /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f4a9f695000)
```
I've executed  ldd on opencl-info and clinfo, and it looks like opencl-info was linked with libstdc++.so.6 library and can find it, but clinfo was not linked with libstdc++.so.6
```
ldd `which opencl-info`
        linux-vdso.so.1 (0x00007ffc3439f000)
        libOpenCL.so.1 => /nix/store/17zkrcamc566r8agsazq1r3i6vb58821-ocl-icd-2.2.10/lib/libOpenCL.so.1 (0x00007f943bb51000)
        libstdc++.so.6 => /nix/store/4l35nqpaiwzhfafrpby1xf7kfik7ai7c-gcc-8.3.0-lib/lib/libstdc++.so.6 (0x00007f943b9c6000)
        libm.so.6 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libm.so.6 (0x00007f943b830000)
        libgcc_s.so.1 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libgcc_s.so.1 (0x00007f943b61a000)
        libc.so.6 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libc.so.6 (0x00007f943b464000)
        libdl.so.2 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libdl.so.2 (0x00007f943b45f000)
        /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/ld-linux-x86-64.so.2 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f943bb75000)
```

```
ldd `which clinfo`
        linux-vdso.so.1 (0x00007ffd457e2000)
        libOpenCL.so.1 => /nix/store/17zkrcamc566r8agsazq1r3i6vb58821-ocl-icd-2.2.10/lib/libOpenCL.so.1 (0x00007f466e6d7000)
        libdl.so.2 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libdl.so.2 (0x00007f466e6d2000)
        libc.so.6 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/libc.so.6 (0x00007f466e51c000)
        /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib/ld-linux-x86-64.so.2 => /nix/store/pnd2kl27sag76h23wa5kl95a76n3k9i3-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f466e6fb000)
```

So I think opencl-info works because libstdc++.so.6 library was already loaded so libigdrcl.so shouldn't load it. As clinfo was not linked with libstdc++.so.6, liigdrcl.so library need to load it, but can't find it.

When I set LD_LIBRARY_PATH
```
export LD_LIBRARY_PATH=/nix/store/ddkfn28jz1xhn7czbxrliiq3ap4m5mln-gcc-8.3.0-lib/lib/
```
clinfo works as expected.

Is it a problem with my config or how intel-compute-runtime was built?

**To Reproduce**
Steps to reproduce the behavior:
1. Install intel-compute-runtime
```
nix-channel --add https://nixos.org/channels/nixpkgs-unstable
nix-channel --update
nix-env -i intel-compute-runtime
```
2. Make link to intel-neo.icd file
3. Run clinfo

**Expected behavior**
clinfo should load libigdrcl.so with correctly linked libstdc++.so.6 library

**Metadata**
```
nix run nixpkgs.nix-info -c nix-info -m
[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.17-200.fc30.x86_64, NixOS, 19.09.1019.c5aabb0d603 (Loris)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3`
 - channels(root): `"nixos-19.09.1019.c5aabb0d603, nixpkgs-20.03pre199995.895874d2145"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72898
