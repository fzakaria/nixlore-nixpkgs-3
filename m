From: "gpevnev" <gpevnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] reattach-to-user-namespace: 2.7 -> 2.8
Date: Wed, 08 Jan 2020 10:57:25 +0000
Message-ID: <77306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77306
X-GitHub-Login: gpevnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add macOS Catalina (10.15) "support".

###### Motivation for this change
On Catalina 10.15.2 previous version raised warning:
`warning: /nix/store/qn9gd6zk196nicm3j7mkbi23n6cfr47v-reattach-to-user-namespace-2.7/bin/reattach-to-user-namespace: unsupported new OS, trying as if it were 10.10`

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @LnL7

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77306
base-commit: d1dbdf0bf4b75a69e4f10b945a3007ce61df3af8
