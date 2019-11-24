From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildBazelPackage: allow specifying whether to remove rules_cc
Date: Sun, 24 Nov 2019 04:45:03 +0000
Message-ID: <74013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74013
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Newer versions of Bazel are moving away from built-in `rules_cc` and instead allow fetching it as an external dependency in a `WORKSPACE` file. If removed in the fixed-output fetch phase, building will fail to download it. This can be seen e.g. in #73097.

The new `rules_cc` live [here](https://github.com/bazelbuild/rules_cc), which say:
> The rules are being incrementally converted from their native implementations in the Bazel source tree.

This PR changes things to allow disabling removing `rules_cc` with a flag to `buildBazelPackage`, set to `true` by default to replicate the behavior today. Additionally, this only affects the `deps` derivations, which are fixed-output, and thus shouldn't affect any packages today.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @abbradar @Profpatsch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74013
base-commit: a1f82db35130229f05203623dd6188c0b3ec4a53
