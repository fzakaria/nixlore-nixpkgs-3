From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] timezone service: use /etc/zoneinfo instead of tzinfo directly
Date: Tue, 11 Oct 2016 11:56:09 +0000
Message-ID: <19449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19449
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Partially fixes #19339. Also probably fixes some other uses of timezones in systemd. Needs https://github.com/NixOS/systemd/pull/7 to fully fix the bug, but can be merged separately.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested in a VM with https://github.com/NixOS/systemd/pull/7 applied to systemd. `timedatectl` now works properly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19449
base-commit: 7b3073e8fa6335a79f8f64ea72d879bc8fc3e53e
