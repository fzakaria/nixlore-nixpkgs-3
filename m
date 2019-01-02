From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libvirt: support proper networking in user session
Date: Wed, 02 Jan 2019 15:07:00 +0000
Message-ID: <53204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53204
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

With the help of ```qemu-bridge-helper``` it's possible for VMs run under ```qemu:///session``` to have proper network access and not resort to user mode networking.

In my case that means I can dump VirtualBox!

~~I am not sure if ```"QEMU_PR_HELPER=/run/current-system/sw/bin/qemu-pr-helper"``` is really the best way to pass in the path to the PR helper but since the qemu package to use is configurable, we need a global path.~~ We are using ```QEMU_PR_HELPER=/run/libvirt/nix-helpers/qemu-pr-helper``` based on @volth's feedback.

Cc: @fpletz

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53204
base-commit: 282041fb7b2cc0fcc031cedfd66b2fbf880fa6ee
