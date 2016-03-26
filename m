From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] avidemux: 2.5.6 -> 2.6.12
Date: Sat, 26 Mar 2016 14:14:17 +0000
Message-ID: <14218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14218
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
###### More

This is a major update and also a cleanup. We now build avidemux UIs to separate build outputs and use a wrapper to join them together, so one wouldn't pull Qt dependencies if he wants Gtk UI. That said, Gtk UI is broken upstream for now, so this package defaults to Qt4. To try using Gtk, you need to use `avidemux.override { withUI = "gtk"; }`.

cc @viric

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14218
base-commit: e781a8257b4312f6b138c7d0511c77d8c06ed819
