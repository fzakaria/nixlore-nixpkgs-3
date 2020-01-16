From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Re-organize the buildkite agent module
Date: Thu, 16 Jan 2020 15:23:43 +0000
Message-ID: <77831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77831
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Improve usability of the buildkite agent module, especially with the version 3.x of the agent.

There are four changes:

* Made `openssh.privateKeyPath` and `openssh.publicKeyPath` optional.
* Made the `meta-deta` confinguration option accept a string dictionary
  instead of a plain string.
* In the version 3.x of buildkite agent `meta-data` is called `tags`. To
  keep support for both 2.x and 3.x versions of the agent, I just added the
  configuration option called `tags` which mirrors `meta-data`.
* In the previous commit it should have been `cfg.package` instead of
  `cfg.buildkite-agent`. This commit fixes that.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77831
base-commit: 33941e49f2f4b350ab5fc0f7103a6f230de01aba
