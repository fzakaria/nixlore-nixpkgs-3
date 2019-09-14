From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pythonPackages.uamq: 1.1.0 -> 1.2.2
Date: Sat, 14 Sep 2019 01:20:55 +0000
Message-ID: <68726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68726
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
 #68361

properly builds and linked
```

$ find ./result/ -name *.so
./result/lib/python3.7/site-packages/uamqp/c_uamqp.cpython-37m-x86_64-linux-gnu.so
$ ldd ./result/lib/python3.7/site-packages/uamqp/c_uamqp.cpython-37m-x86_64-linux-gnu.so
        linux-vdso.so.1 (0x00007ffefe449000)
        libssl.so.1.1 => /nix/store/nrnnvdy72487sv5n83qa04lafbl6nbcl-openssl-1.1.1c/lib/libssl.so.1.1 (0x00007f821ee62000)
        libcrypto.so.1.1 => /nix/store/nrnnvdy72487sv5n83qa04lafbl6nbcl-openssl-1.1.1c/lib/libcrypto.so.1.1 (0x00007f821eb73000)
        libpython3.7m.so.1.0 => /nix/store/k0igqpz995nmxwf6piyd5jjpcc7gcnyc-python3-3.7.4/lib/libpython3.7m.so.1.0 (0x00007f821e831000)
        libpthread.so.0 => /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/lib/libpthread.so.0 (0x00007f821e810000)
        libc.so.6 => /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/lib/libc.so.6 (0x00007f821e65a000)
        libdl.so.2 => /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/lib/libdl.so.2 (0x00007f821e653000)
        libcrypt.so.1 => /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/lib/libcrypt.so.1 (0x00007f821e619000)
        libncursesw.so.6 => /nix/store/kvia4rwy9y4wis4v2kb9y758gj071p5v-ncurses-6.1-20190112/lib/libncursesw.so.6 (0x00007f821e5a7000)
        libutil.so.1 => /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/lib/libutil.so.1 (0x00007f821e5a2000)
        libm.so.6 => /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/lib/libm.so.6 (0x00007f821e40c000)
        libgcc_s.so.1 => /nix/store/6yaj6n8l925xxfbcd65gzqx3dz7idrnn-glibc-2.27/lib/libgcc_s.so.1 (0x00007f821e1f4000)
        /nix/store/iykxb0bmfjmi7s53kfg6pjbfpd8jmza6-glibc-2.27/lib64/ld-linux-x86-64.so.2 (0x00007f821f104000)
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @
```
[2 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/68726
4 package were build:
python27Packages.azure-servicebus python27Packages.uamqp python37Packages.azure-servicebus python37Packages.uamqp
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68726
base-commit: a412701c8de181777558677b16be0bfed6eba519
