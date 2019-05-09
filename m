From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kubernetes: 1.13.5 -> 1.13.6
Date: Thu, 09 May 2019 07:55:41 +0000
Message-ID: <61182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61182
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Bump kubernetes revision.

Tests run clean locally:
```
$ nix-build nixos/release.nix -A tests.kubernetes.dns.singlenode -A tests.kubernetes.dns.multinode -A tests.kubernetes.rbac.singlenode -A tests.kubernetes.rbac.multinode
/nix/store/3mir42ixsa0c9jqf3g27nqa2p49ivgaj-vm-test-run-kubernetes-dns-singlenode
/nix/store/nzj809jb8swd0g78h70csrs7kdkpwgp0-vm-test-run-kubernetes-dns-multinode
/nix/store/f8iqn98k7r8m6ll51k0j7hnn4cipwin6-vm-test-run-kubernetes-rbac-singlenode
/nix/store/3mdg3x892z25r3ywp5szn264gs9kd6p7-vm-test-run-kubernetes-rbac-multinode
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61182
base-commit: 096e2f137b64bb03f073f2cb8b3794cd0eff86d7
