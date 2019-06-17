From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgsStatic.gcc8 fails to build on unstable
Date: Mon, 17 Jun 2019 07:45:07 +0000
Message-ID: <63293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63293
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
gcc -c -DHAVE_CONFIG_H -O2 -g -I/nix/store/637r9rfg768z29sqa9ppajjnkskszrja-glibc-2.27-dev/include -B/nix/store/db2fz1d8hka8xcyw4755ks081ljxwgac-glibc-2.27/lib/ -idirafter /nix/store/637r9rfg768z29sqa9ppajjnkskszrja-glibc-2.27-dev/include -idirafter /nix/store/d8k7bv2w9g669dv7r9z4wrr9cnzdncdv-gcc-7.4.0/lib/gcc/x86_64-unknown-linux-gnu/7.4.0/include-fixed  -Wl,-L/nix/store/db2fz1d8hka8xcyw4755ks081ljxwgac-glibc-2.27/lib -Wl,-rpath -Wl,/nix/store/db2fz1d8hka8xcyw4755ks081ljxwgac-glibc-2.27/lib -Wl,-L/nix/store/db2fz1d8hka8xcyw4755ks081ljxwgac-glibc-2.27/lib  -I. -I../../../gcc-8.3.0/libiberty/../include  -W -Wall -Wwrite-strings -Wc++-compat -Wstrict-prototypes -Wshadow=local -pedantic  -D_GNU_SOURCE ../../../gcc-8.3.0/libiberty/simple-object-elf.c -o simple-object-elf.o
/nix/store/xv4daxyqasmaxd5q09gk2lr4l7kwg7v2-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/zd29705kj5wny2hnnl67zxpgxbm6fwzz-x86_64-unknown-linux-musl-stage-final-gcc-debug-7.4.0/lib/gcc/x86_64-unknown-linux-musl/7.4.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
/nix/store/xv4daxyqasmaxd5q09gk2lr4l7kwg7v2-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/zd29705kj5wny2hnnl67zxpgxbm6fwzz-x86_64-unknown-linux-musl-stage-final-gcc-debug-7.4.0/lib/gcc/x86_64-unknown-linux-musl/7.4.0/crtend.o: relocation R_X86_64_32 against `.ctors' can not be used when making a shared object; recompile with -fPIC
/nix/store/xv4daxyqasmaxd5q09gk2lr4l7kwg7v2-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: final link failed: nonrepresentable section on output
collect2: error: ld returned 1 exit status
make[3]: *** [Makefile:377: liblto_plugin.la] Error 1
make[3]: Leaving directory '/build/build/lto-plugin'
make[2]: *** [Makefile:291: all] Error 2
make[2]: Leaving directory '/build/build/lto-plugin'
make[1]: *** [Makefile:9623: all-lto-plugin] Error 2
make[1]: *** Waiting for unfinished jobs....
```
### Steps to reproduce
```
nix-build '<nixpkgs>' -A pkgsStatic.gcc8
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.50, NixOS, 19.09pre182743.7815c86c104 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre182743.7815c86c104"`
 - channels(tobim): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63293
