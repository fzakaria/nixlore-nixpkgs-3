From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] czmq: v3.0.2 -> v4.0.2
Date: Sat, 18 Feb 2017 19:36:08 +0000
Message-ID: <22955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22955
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

It looks like `czmqpp` is no longer maintained. However, it requires `czmq v3.0.2` so this commit creates `czmq3` and `czmq4` to workaround that. `czmq` now points to `czmq4`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22955
base-commit: 492101dfce919350d1897f8c96ff402e7ca53827
