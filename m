From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: xserver typematic configuration options
Date: Sat, 01 Oct 2016 19:50:19 +0000
Message-ID: <19143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19143
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The default key repeat delay and interval are frustratingly slow, so I have to run something like `xset r rate 200 60` from my `~/.xsession` and from a terminal whenever I plug in a keyboard. Instead of jumping through those hoops, we ought to have a way to declare the seat defaults for typematic settings, which is what this PR provides.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This allows one to set the seat defaults for keyboard auto-repeat delay
and rate.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19143
base-commit: 8cb56939554f155b422f672b5dad745c5c06ddc5
