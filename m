From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proot doesn't build with enableStatic = true
Date: Fri, 19 Aug 2016 20:03:45 +0000
Message-ID: <17854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17854
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`proot` has a flag called `enableStatic` that presumably is supposed to enable static builds, but it doesn't work.

```
[copumpkin@nixos:~/nixpkgs-2]$ git rev-parse HEAD
4574f22841d23a12fc135af74f198c4313002f4a

[copumpkin@nixos:~/nixpkgs-2]$ git status
On branch master
Your branch is up-to-date with 'origin/master'.
nothing to commit, working directory clean

[copumpkin@nixos:~/nixpkgs-2]$ nix-build -E "(import ./. {}).proot.override { enableStatic = true; }"
these derivations will be built:
  /nix/store/wr1g3yss9rmv8563mdvsvvpzdqf9jbn2-proot-5.1.0.drv
building path(s) ‘/nix/store/zywjrvzwi7j1wqwm7l2ibvlcizr0ygw3-proot-5.1.0’
unpacking sources
unpacking source archive /nix/store/cla8vwxi9c5vf1bafxs6fm6rvrb0z7y2-proot-v5.1.0-src
source root is proot-v5.1.0-src
patching sources
configuring
no configure script, doing nothing
building
make flags: SHELL=/nix/store/d44582rghk696yw704sh5nbvbpnm69iv-bash-4.3-p42/bin/bash -C src   
make: Entering directory '/tmp/nix-build-proot-5.1.0.drv-0/proot-v5.1.0-src/src'
make: [GNUmakefile:119: .check_process_vm] Error 1 (ignored)
make: [GNUmakefile:119: .check_seccomp_filter] Error 1 (ignored)
  GEN   build.h
  CC    cli/cli.o
  CC    cli/proot.o
  CC    cli/note.o
  CC    execve/enter.o
  CC    execve/exit.o
  CC    execve/shebang.o
  CC    execve/elf.o
  CC    execve/ldso.o
  CC    execve/auxv.o
  CC    execve/aoxp.o
  CC    path/binding.o
  CC    path/glue.o
  CC    path/canon.o
  CC    path/path.o
  CC    path/proc.o
  CC    path/temp.o
  CC    syscall/seccomp.o
  CC    syscall/syscall.o
  CC    syscall/chain.o
  CC    syscall/enter.o
  CC    syscall/exit.o
  CC    syscall/sysnum.o
  CC    syscall/socket.o
  CC    syscall/heap.o
  CC    tracee/tracee.o
  CC    tracee/mem.o
  CC    tracee/reg.o
  CC    tracee/event.o
  CC    ptrace/ptrace.o
  CC    ptrace/user.o
  CC    ptrace/wait.o
  CC    extension/extension.o
  CC    extension/kompat/kompat.o
  CC    extension/fake_id0/fake_id0.o
  CC    loader/loader.o
  CC    loader/assembly.o
  LD    loader/loader
  GEN   loader/loader-wrapped.o
  CC    loader/loader-m32.o
  CC    loader/assembly-m32.o
  LD    loader/loader-m32
  GEN   loader/loader-m32-wrapped.o
  LD    proot
/nix/store/lfvkcv5kvcpjlmsxcn9nv0lhcg5h2zyp-binutils-2.26.1/bin/ld: cannot find -ltalloc
/nix/store/lfvkcv5kvcpjlmsxcn9nv0lhcg5h2zyp-binutils-2.26.1/bin/ld: cannot find -lc
collect2: error: ld returned 1 exit status
make: *** [GNUmakefile:151: proot] Error 1
rm .check_process_vm.o loader.exe loader-m32.exe .check_seccomp_filter.o
make: Leaving directory '/tmp/nix-build-proot-5.1.0.drv-0/proot-v5.1.0-src/src'
builder for ‘/nix/store/wr1g3yss9rmv8563mdvsvvpzdqf9jbn2-proot-5.1.0.drv’ failed with exit code 2
error: build of ‘/nix/store/wr1g3yss9rmv8563mdvsvvpzdqf9jbn2-proot-5.1.0.drv’ failed

```

cc @wavewave @nckx as maintainers of the package

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17854
