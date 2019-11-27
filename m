From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/gitlab-runner: reload on config change
Date: Wed, 27 Nov 2019 22:05:13 +0000
Message-ID: <74379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74379
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current module on master is broken with gitlab-runner 12.5.0 as it tries to create a `Config.toml` lock next to it's config file, which is located in the nix store and thus not writable.

This fixes this issue.

Also with this change it is no longer required to restart the runner on every
change. Instead it can just reload it's config while running.

This is an alternative to https://github.com/NixOS/nixpkgs/pull/53048 with the additional advantage that the config is located in the usual location under `/etc`.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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

###### Notify maintainers

cc @max-wittig @zimbatm @globin @makefu @fpletz @flokli @bgamari

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74379
base-commit: 0ee0489d42e6f0df5991113caee6feae97bca057
