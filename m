From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] musl service pack
Date: Mon, 13 Jun 2016 19:37:19 +0000
Message-ID: <16217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16217
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

checked with readelf to make sure there isn't any leakage. (on all tested platforms)

```
0x0000000000000001 (NEEDED)             Shared library: [libc.so]
0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/jxidsh8n95901m8i5yvzxxnk4azhqg2g-gcc-hello-0.0.1/lib64:/nix/store/jxidsh8n95901m8i5yvzxxnk4azhqg2g-gcc-hello-0.0.1/lib:/nix/store/wdk2l0n50qy1jy62i211b896hirfwrkb-libgcc-5.3.0/lib:/nix/store/16c974l1kqra3cr475gcgy2gsii45liq-musl-1.1.14/lib]
```

```
result/bin/hello: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), dynamically linked, interpreter /nix/store/16c974l1kqra3cr475gcgy2gsii45liq-musl-1.1.14/lib/libc.so, not stripped
```

built and tested an arm-unknown-linux-musleabi cross toolchain (depends on #15867, gcc6) 

built and tested a clang based toolchain, even the bsds still have a libgcc package. I think it should be it's own package. It's currently provided by the glibc package.

It appears I was reading outdated information, need to investigate the libgcc dependency further:
https://svnweb.freebsd.org/base?view=revision&revision=260849

``` nix
clangWrapSelf = build: callPackage ../build-support/cc-wrapper {
    cc = build;
    isClang = true;
    stdenv = clangStdenv;
    libc = musl;
    extraPackages = [ libgcc libcxx libcxxabi ];
    nativeTools = false;
    nativeLibc = false;
  };
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16217
base-commit: 7ae1e9bb6ddf914b660e8c18102d3373d5fdc975
