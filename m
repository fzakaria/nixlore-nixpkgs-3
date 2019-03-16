From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hardinfo: fix not finding libc
Date: Sat, 16 Mar 2019 22:35:26 +0000
Message-ID: <57771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57771
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
On NixOS 18.09 (I don't think master behaves differently), running `hardinfo` from a terminal and accessing the "Summary" section under "Computer" will show an error in said terminal that accessing `/lib/libc.so.6` failed.

This PR fixes this by `substituteInPlace`ing the affected line with `${stdenv.glibc.out}/lib/libc.so.6` (taken from other packages' solutions). The message goes away, though the report does not appear to have changed…

---

There is another error message when accessing the Battery option under Devices, where it will repeatedly print
```
sh: -c: This option requires an argument.
```
that I don't know how to fix, [but it's more likely to get fixed in this much newer fork](https://github.com/lpereira/hardinfo/issues/267), problem being that there hasn't been a release since _0.5.1 in 2009 either_ because of some minor blockers.

Perhaps we should consider switching to that fork and pinning a recent commit [like Ubuntu did](https://packages.ubuntu.com/bionic/hardinfo) instead of waiting for upstream to publish a new version after 10 years of code changes since 0.5.1.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57771
base-commit: 44b5166f9136bc16adda3d8c83f2b12a2ee78f1b
