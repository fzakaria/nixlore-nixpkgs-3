From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libvpx: 1.4.0 -> 1.5.0
Date: Sun, 01 May 2016 14:37:33 +0000
Message-ID: <15136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15136
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Here are the [CHANGELOG](https://github.com/webmproject/libvpx/blob/v1.5.0/CHANGELOG) and the [diff of `configure --help` between 1.4.0 and 1.5.0](https://gist.github.com/taku0/daf345870bbf569dbc0cc75e4bdd05f1).

VP10 doesn't seems to be enabled yet. There is `--enable-vp10` flag in the configure script but vp10 directory does not exist for v1.5.0 tag (it exists in the master branch).

Firefox 46.0 requires `libvpx` 1.5.0, so that it is disabled temporarily: https://github.com/NixOS/nixpkgs/commit/930d243ea490c1cbb5d70b514a70f2d9c989b25f.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15136
base-commit: 5508687ec21ad43baac96443728ccce527954ee7
