From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libseccomp: 2.3.1 -> 2.3.2 + fixed scmp_sys_resolver
Date: Tue, 28 Feb 2017 23:00:23 +0000
Message-ID: <23303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23303
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
- `libseccomp` is updated to 2.3.2
- `scmp_sys_resolver` is fixed (it could not find libseccomp.so.2 shared library before)

Up to now the `scmp_sys_resolver` command was not working because the bin could not find its shared lib :

>[demo@nixos:~/testbuild/libseccomp]$ scmp_sys_resolver 
>scmp_sys_resolver: error while loading shared libraries: libseccomp.so.2: cannot open shared object file: No such file or directory`

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23303
base-commit: 73ccc49448447174a198dd6feeb339eb6740844c
