From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] uwimap pollution of `include/`
Date: Mon, 04 Dec 2017 09:20:14 +0000
Message-ID: <32302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32302
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Initially I just wanted to upgrade weechat from version 1.9.8 to 2.0. Since weechat now supports PHP as a script language I added PHP support to our Weechat derivation.
While testing my changes I noticed that weechat wouldn't find a mysterious `<unix.h>` file. Digging a bit deeper that file originated from `uwimap` (which is a dependency of PHP's imap plugin).

In 2015 someone noticed this and "fixed" it in 8c125c0c7448086cb4bd8dafd1f798d8697fcd78.

This PR now tries to correct the situation without the hack that was introduced.

Inspired by the way Debian installs the uwimap headers I moved them to `include/c-client` which seems to be the correct path for them.

I built PHP multiple times with the changes in this set I just didn't have the time / power to recompile everything that might potentially depend on PHP (yet).

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32302
base-commit: 5b53774f89ee4288554d5f45cf58c74787e421fb
