From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixopsUnstable: 1.7pre2764_932bf4 -> 2.0.0-pre
Date: Fri, 27 Mar 2020 23:57:01 +0000
Message-ID: <83548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83548
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is a an early draft of what NixOps 2.0 plugin management could look like based on https://github.com/NixOS/nixops/pull/1256.

This adds a new top-level attribute `nixops2Unstable` that has a function called `withPlugins`.

To build NixOps with the AWS plugin enabled (the only one packaged so far) you'd use this expression:
``` nix
nixops2Unstable.withPlugins (
  ps: [
    ps.nixopsaws
  ]
)
```
Where `ps` is the pythonPackages set created for `nixops2Unstable`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

cc @grahamc @AmineChikhaoui

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83548
base-commit: ab5a9d5746c910ceb9b60193bf135510c3f32010
