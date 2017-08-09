From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv-setup: use `set -u`
Date: Wed, 09 Aug 2017 05:25:57 +0000
Message-ID: <28057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28057
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

For my cross work, I need to make some fairly in-depth changes to stdenv's setup. This, and other development, is var easier with `set -u` as a debugging aid.

Care is taken to `set +u` when running hooks so as to not break existing packages. Eventually, we might try to use `set -u` everywhere but that is a far larger project.

###### Things done

Please check what applies. Note that these are not hard requirements but merely serve as information for reviewers.

- [x] https://hydra.mayflower.de/jobset/mayflower/hydra-jobs-production has only non-bash failures. Thanks @globin!
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built stdenv on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [x] Tested `nix-shell` still works on macOS
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC @orivej

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28057
base-commit: 46930ef3e64ce0b717e1ce25a39edf71095e479f
