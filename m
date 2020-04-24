From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Fri, 24 Apr 2020 11:29:38 +0000
Message-ID: <85930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

This is the Microsoft implementation of the Language Server Protocol server for Python, used to support IDE features in compatible development environments.

Nixpkgs already includes this, sort of--it's already bundled as part of [vscode-extensions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/vscode-extensions/python/default.nix#L31). However, the way it is bundled isn't ideal--it's simply downloaded from an API under `https://pvsc.azureedge.net`. I read that this is not recommended, since this URL is more of an internal API for VSCode. Downloading binaries also doesn't let us use the most recent code on the master branch of Github.

Instead, this PR a) builds the language server from source and b) exposes it as a top-level application, so it can be installed/used independently of VSCode.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] Ubuntu
- [N/A] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [N/A] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85930
base-commit: ee032804f859c45817d971046607765121b38ab5
