From: "kylewlacy" <kylewlacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libbluray: fix Java build
Date: Fri, 08 Jun 2018 06:14:28 +0000
Message-ID: <41660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41660
X-GitHub-Login: kylewlacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The following command currently fails to build:
```bash
nix-build -E 'with import <nixpkgs> { }; libbluray.override { withJava = true; }'
```
That is, enabling the `withJava` option in libbluray fails to build, due to a patch that fails to apply. This PR updates the patch so it successfully applies to the source for libbluray v1.0.2. This patch is only applied when `withJava` is true.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/41660
base-commit: 7fc58ea6a742d8f9440d6c50faac5d4523f5c87e
