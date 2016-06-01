From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] modules.resolved: Enhance by upstream options
Date: Wed, 01 Jun 2016 14:19:36 +0000
Message-ID: <15897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15897
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently it is not possible to set options in resolved.conf.
I added all official options that are supported - hopefully with sane defaults, using current nixos options where possible (I'm not entirely sure about the `domains` option, should this use `search` or `domain` or a mix of both?)
See [man resolved.conf](https://www.freedesktop.org/software/systemd/man/resolved.conf.html)
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC: @edolstra if you find the time

I intentionally did not break the lines in the descriptions since these are used inside the manual and shown by `nixos-option`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15897
base-commit: f5471374250ccc2d0f94dd130fd113beb593725e
