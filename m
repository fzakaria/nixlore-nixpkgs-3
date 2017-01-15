From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] /bin/sh -> ${stdenv.shell}
Date: Sun, 15 Jan 2017 12:57:41 +0000
Message-ID: <21905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21905
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Use `${stdenv.shell}` in `pkgs/build-support` and `pkgs/servers`.

Address a subset of https://github.com/NixOS/nixpkgs/issues/183, #1424.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21905
base-commit: 8366525cbf40920f11663e33bcddde1e4787fd89
