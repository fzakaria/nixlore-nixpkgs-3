From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: Improve `set -u` compliance
Date: Mon, 14 Aug 2017 19:35:37 +0000
Message-ID: <28269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28269
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

While working on https://github.com/NixOS/nixpkgs/pull/26805 I hit a bug in cc-wrapper. Not sure whether anything in practice would excise the bug, but this should fix it.

Also changed the others to use `${foo+"${foo[@]}"}` in lieu of `set +u`. While this is more noisy, I think it is more maintainable as the hack isn't control-flow based.

When we fix `nix-shell` and update the bootstrap tools, we can get rid of these.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built stdenv on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC @orivej

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28269
base-commit: 9eb901b70ddda39b714619804864f4d4c06a2edd
