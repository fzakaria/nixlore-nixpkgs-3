From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k3b: separate wrapper derivation to easily override cdrtools (e.g. with cdrkit)
Date: Tue, 31 Jul 2018 17:23:37 +0000
Message-ID: <44268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44268
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit replaces the dependency on
cdrtools with a dependency on cdrkit.
The change affects the PATH seen by k3b (set by a wrapper);
k3b finds the required binaries by itself.

Advantage of cdrkit:
Based on experiment (by committer),
it permits writing optical media without superuser privileges.

Advantage of cdrtools:
It seems well supported and allows writing blu-ray media
(at least that's what the k3b feature list claims).

This commit should fix
https://github.com/NixOS/nixpkgs/issues/19154 .

###### Motivation for this change

Writing optical media should work without superuser privileges.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`): k3b fails with same error that also occurs without this commit, which is probably due to NixOS 18.03 environment: `qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""`
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @Phreedom @svanderburg

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44268
base-commit: 558c032e53141f0f53536f0f2a5ac4741ba024b9
