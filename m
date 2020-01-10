From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] remove old gradle versions
Date: Fri, 10 Jan 2020 03:29:03 +0000
Message-ID: <77417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77417
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As noted in #58528, it would be nice to remove old gradle versions.
In #75546 the dependency for an old gradle version was removed in jd-gui, but this was done by downloading gradle via the gradle wrapper in a fixed-output derivation, which is not nice and can be avoided.
The last remaining culprit was mxisd, which seems to build fine with latest gradle too, and the NixOS test for it also ran fine, but the @mguenter should check again that it does not cause more subtle problems.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc gradle @groodt @xeji
cc jd-gui @averelld
cc mxisd @mguentner

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77417
base-commit: e116b4b331b855653be114b7a26e4a20fdc95b3e
