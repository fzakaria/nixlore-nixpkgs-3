From: "tvon" <tvon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gocd-server: add startupOptions, empty extraOptions
Date: Sat, 10 Sep 2016 22:12:01 +0000
Message-ID: <18500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18500
X-GitHub-Login: tvon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Avoiding unexpected behavior.

`services.gocd-server.extraOptions` has a default value which seems surprising given other "extraOptions" values are empty (including that for gocd-agent).  Given that default value seems important, it was moved to `startupOptions` to mirror how gocd-agent is configured, and the default was removed for `extraOptions`.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18500
base-commit: ffddcc8807df28c4a7232e4bf1e53b210e1b0276
