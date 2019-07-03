From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] lsb-release: Fix/replace with a custom Bash script
Date: Wed, 03 Jul 2019 18:14:32 +0000
Message-ID: <64258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64258
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See #22729 and #23175.

TODOs:
- [x] Choose a license (I used MIT because Nixpkgs uses it, but we could also use something else)
- [x] Replace cat and getopt with references to the Nix store
- [x] Determine if we want to fallback to other files than `/etc/os-release`
  - Could be nice for non-NixOS systems, but probably problematic to implement as the format of the
other files is most likely not standardized.
  - We'll skip this for now.
- [x] Verify the output (LGTM, but I might have missed something)
  - Thanks @davidak for checking it as well and posting additional examples
- [x] Verify that the script is secure and robust
  - Note: Some variables are unnecessary quoted (e.g. the ones which are either 0 or 1) and the variables sourced from `/etc/os-releases` are not quoted (but that file should always be owned by root).
  - Should be ok, all important variables are quoted. And this script doesn't run with any elevated privileges.
- ...

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64258
base-commit: ef8addb9196aae1e7c6533dad08460318e125ba0
