From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pulseaudio nixos: do not force start pulseaudio.service and use upstream units
Date: Wed, 04 Jan 2017 05:38:11 +0000
Message-ID: <21633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21633
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently, systemd will spawn a ```pulseaudio.service``` for each user when the user logs on interactively because we are unconditionally starting it.

This is bad.

"each user" above also means "root".

This is very bad.

What we should do instead is to socket activate it so it is only started when needed.

The PR does the following:
  1. Removes the loading of the service by ```default.target```.
  2. Uses the unit files from upstream instead of defining our own.

I have left in 2 NixOS custom config directives, so the configuration should be the same as when we were providing our own.

I don't know what the purpose is of setting DISPLAY in the service environment, but I left it in to avoid changing too many things at the same time.

This PR works perfectly fine under KDE5, but I am yet to test it out with XFCE.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21633
base-commit: fa89f84c546b2f7e669cacb4e457e2460a487e0a
