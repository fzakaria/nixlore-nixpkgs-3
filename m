From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hunspell: 1.3.3 -> 1.6.1
Date: Sun, 23 Apr 2017 02:49:27 +0000
Message-ID: <25136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25136
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Firefox 53 requires newer Hunspell.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I could not test `qtwebkit-plugins` because `qutebrowser` is broken with both Hunspell 1.3 and 1.6: `This application failed to start because it could not find or load the Qt platform plugin "xcb" in "".`
Nor i cloud not test `mudlet` because I could not build it with Hunspell 1.3.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25136
base-commit: 0feca1abb6ebca219ebd405e0e394aed5b100236
