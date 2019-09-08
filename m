From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exa: adopt installShellFiles
Date: Sun, 08 Sep 2019 22:11:32 +0000
Message-ID: <68329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68329
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also declare a separate "man" output.

###### Motivation for this change
This is mostly to demonstrate usage of `installShellFiles`, and so I don't have to remember to do this the next time the package actually updates.

Declaring the "man" output is basically just because why not. I'm not sure what practical benefit to using a separate "man" output is, but as long as it's there, we may as well use it. `nix-env` will install manpages by default these days so this shouldn't affect end users.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

The old and new file trees are identical.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68329
base-commit: 462cdb9aacb60a1105b7eacf34422d8d493f3394
