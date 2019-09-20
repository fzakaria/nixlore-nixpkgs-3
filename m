From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] Avoid subshells
Date: Fri, 20 Sep 2019 03:53:12 +0000
Message-ID: <69131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69131
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Subshells take a significant amount of time during `nix-shell` startup process.
This PR replaces the most overly used subshell invocations in `setup.sh` and `bintools-wrapper`.

###### Benchmark
```sh
time nix-shell -I nixpkgs=/path/to/nixpkgs -p stdenv --run :
# 0.7s → 0.4s

time nix-shell -I nixpkgs=/path/to/nixpkgs -p i3.buildInputs --run :
# 8.0s → 1.3s
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Further work

If someone wants to hunt remaining subshell invocations, there is a possible starting point:

Inside nix-shell:
```sh
time bash $stdenv/setup

PS4=$'+\x1b[31m(${BASH_SOURCE}:${LINENO}): ${FUNCNAME[0]:+${FUNCNAME[0]}(): }\x1b[m' strace -f -e process bash -x $stdenv/setup
# ^ search for `clone(` in the output
```
###### Notify maintainers

cc @Ericson2314 @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69131
base-commit: f81d43b94cabb35acff0b419fd5a4530e1dff337
