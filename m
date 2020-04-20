From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] gitlab:12.8.8 -> 12.8.9
Date: Mon, 20 Apr 2020 15:22:39 +0000
Message-ID: <85623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85623
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

  - gitaly: 12.8.8 -> 12.8.9
  - gitlab-workhorse: 8.21.1 -> 8.21.2
  - gitlab: 12.8.8 -> 12.8.9
    See
    https://about.gitlab.com/releases/2020/04/14/critical-security-release-gitlab-12-dot-9-dot-3-released/
    for details.
  - gitlab: support passing --rev to the `update-all` script
    While it's already possible to invoke `update-data` with the `--rev`
    argument, one still needs to run all later phases manually.
    Fix this, by having `update-all` also accept a `--rev` argument, and
    pass it down to `update-data`.
    Also, make the help text a bit more usable, by suggesting the usual
    versioning scheme used these times.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/85623
base-commit: 6ba4ef6580fd1e28dc454633953294365f8327ea
