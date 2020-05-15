From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] vdirsyncer: Convert to a python module
Date: Fri, 15 May 2020 06:10:24 +0000
Message-ID: <87865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87865
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`khal`, is importing `vdirsyncer` as a python module in it's checkPhase. However, as of currently, khal is being called with the argument `pkgs`and then `khal` is using `pkgs.vdirsyncer` in it's `checkInputs`. This is problematic if you want to write an overlay that would (e.g):

- Use python38 for khal.
- vdirsyncer is overridden to use Python38.

Without this patch, doing either of the following will make the build of khal fail. It was partially discussed in https://github.com/NixOS/nixpkgs/pull/85993 but this PR is smaller so hopefully it'll be easier to review it.

Plus that, `vdirsyncerStable` seems pretty broken, and it was marked as so accordingly.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87865
base-commit: f6bfb371cba2b5a02f200c2747c1fe2c72bd782f
