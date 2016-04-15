From: "cruegge" <cruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] xsession: Update DBus activation environment
Date: Fri, 15 Apr 2016 20:08:48 +0000
Message-ID: <14741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14741
X-GitHub-Login: cruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is a slightly hackish way of solving #10577 as described in my comment there and in the commit message. While the bug only directly affects Gnome, the broader issue of an incomplete environment for DBus activation may also affect other cases, so I thought it would be a good choice to update the environment generally. The downside of the way I did this are the ad-hoc escaping and the dependency on glib for `gdbus` (I couldn't get the escaping right with `dbus-send`).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14741
base-commit: b48172ea72f9be2bae7c3a223bc83bf9088d2ec1
