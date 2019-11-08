From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox: use rustc 1.38.0
Date: Fri, 08 Nov 2019 14:57:25 +0000
Message-ID: <73050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73050
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Firefox 70.0.1 requires rustc 1.38.0.
https://github.com/NixOS/nixpkgs/issues/73023
https://github.com/NixOS/nixpkgs/pull/73039

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Building now.  Log shows that rustc 1.38.0 is being used.
```
 0:06.65(B checking for rustc... /nix/store/67g9f6aagwwnkfbblsk8cd7rldl24vpa-rustc-1.38.0/bin/rustc(B
 0:06.65(B checking for cargo... /nix/store/v1yq6gjwqdl8k2im7bn1194rg85vnvg4-cargo-1.38.0/bin/cargo(B
 0:06.77(B checking rustc version... 1.38.0(B
 0:06.78(B checking cargo version... 1.38.0(B
```
###### Notify maintainers

cc @edolstra @andir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73050
base-commit: a2429cffa3451f3d5c8e80a295663fef0a96bd9b
