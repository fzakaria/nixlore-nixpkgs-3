From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libpfm: enable static build
Date: Thu, 26 Sep 2019 08:34:11 +0000
Message-ID: <69483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69483
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `pkgsStatic` build on Linux fails with the following:
```
$ nix-build pkgsStatic.libpfm
...
/nix/store/gkq6rh8nj8i7prh4c9rawhwrk5g20cfx-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/c2yk9q5j6h15rvw83ry99df8lzak0bkx-gcc-debug-8.3.0-x86_64-unknown-linux-musl-stage-final/lib/gcc/x86_64-unknown-linux-musl/8.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
/nix/store/gkq6rh8nj8i7prh4c9rawhwrk5g20cfx-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: /nix/store/c2yk9q5j6h15rvw83ry99df8lzak0bkx-gcc-debug-8.3.0-x86_64-unknown-linux-musl-stage-final/lib/gcc/x86_64-unknown-linux-musl/8.3.0/crtend.o: relocation R_X86_64_32 against `.ctors' can not be used when making a shared object; recompile with -fPIC
/nix/store/gkq6rh8nj8i7prh4c9rawhwrk5g20cfx-x86_64-unknown-linux-musl-binutils-2.31.1/bin/x86_64-unknown-linux-musl-ld: final link failed: nonrepresentable section on output
collect2: error: ld returned 1 exit status
make[1]: *** [Makefile:380: libpfm.so.4.10.1] Error 1
make[1]: Leaving directory '/build/libpfm-4.10.1/lib'
make: *** [Makefile:49: all] Error 2
builder for '/nix/store/378h35wdwnmxkkkzbjv86m0jcdnh61rw-libpfm-4.10.1-x86_64-unknown-linux-musl.drv' failed with exit code 2
error: build of '/nix/store/378h35wdwnmxkkkzbjv86m0jcdnh61rw-libpfm-4.10.1-x86_64-unknown-linux-musl.drv' on 'ssh://nicolas@zrh-3' failed: builder for '/nix/store/378h35wdwnmxkkkzbjv86m0jcdnh61rw-libpfm-4.10.1-x86_64-unknown-linux-musl.drv' failed with exit code 2
builder for '/nix/store/378h35wdwnmxkkkzbjv86m0jcdnh61rw-libpfm-4.10.1-x86_64-unknown-linux-musl.drv' failed with exit code 1
error: build of '/nix/store/378h35wdwnmxkkkzbjv86m0jcdnh61rw-libpfm-4.10.1-x86_64-unknown-linux-musl.drv' failed
```
By specifying `CONFIG_PFMLIB_SHARED=n` we [disable the shared libraries](https://sourceforge.net/p/perfmon2/libpfm4/ci/master/tree/Makefile#l83).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @nbp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69483
base-commit: 7d7bd8aa331c4f2447649d12dbfc86a02d32c297
