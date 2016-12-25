From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] firefox, thunderbird: add updateScript
Date: Sun, 25 Dec 2016 08:43:27 +0000
Message-ID: <21405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21405
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Automating updating packages (#20844).

```
nix-shell maintainers/scripts/update.nix --argstr package firefox-unwrapped
nix-shell maintainers/scripts/update.nix --argstr package firefox-esr-unwrapped
nix-shell maintainers/scripts/update.nix --argstr package thunderbird
```

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc: @garbas

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21405
base-commit: 1d67f6e3eafc2c5f9a7f8b986f2f18d027cd2b2f
