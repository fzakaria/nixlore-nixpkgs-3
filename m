From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] broadcom-sta: patch for 5.1+
Date: Sat, 18 May 2019 08:47:19 +0000
Message-ID: <61662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61662
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The broadcom-sta package wasn't compiling on kernel 5.1.0. It calls a get_ds() function, which was removed. get_ds() was simply defined as KERNEL_DS, so replacing that function call with KERNEL_DS seems to have fixed things. I pulled the patch from archlinux. Here are some relevant bug reports:
https://bugs.gentoo.org/685214
https://bugs.archlinux.org/task/62604

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61662
base-commit: 31fdac08d34e15a7ac6dbaf88036493ada1f41e1
