From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] csvkit: 0.9.1 -> 1.0.2
Date: Mon, 01 May 2017 19:18:17 +0000
Message-ID: <25404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25404
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upgrade csvkit so that we can remove dateutil old versions (see #25375).
In order to upgrade csvkit, we need to update the following packages too

agate -> 1.6.0
agate-dbf -> 0.2.0
agate-excel -> 0.2.1
agate-sql -> 0.5.2 (new)
dbf -> 0.96.8
python-slugify -> 1.2.4

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25404
base-commit: c5badb123a2dd6e2b38dcd2ddbe73e13dc6b554f
