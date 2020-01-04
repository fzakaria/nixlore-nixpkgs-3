From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tsocks: Add types to the options
Date: Sat, 04 Jan 2020 16:02:41 +0000
Message-ID: <76939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76939
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
In response to #76184.

###### Things done
Type-infer the options, trying to be most reasonable.
`enable` is treated as a boolean in the code.
`server` has to be a string and it doesn't make sense to merge multiple values.
`config` is text. Oddly enough the existing code causes a merge with any user-selected value under the deprecated `types.string` rules. I decided `types.lines` was a safe enough replacement since blank lines aren't significant in the tsocks.conf format.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)) **don't think there are any**
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` **inapplicable**
- [ ] Tested execution of all binary files (usually in `./result/bin/`) **inapplicable**
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after) **inapplicable**
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

**unclear**: Module is deprecated and abandonned.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76939
base-commit: cef68c4580f1d5bb648d0c7ce969f696fa1a2459
