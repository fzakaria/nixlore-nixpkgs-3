From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnome3.mutter: fix crash on startup with nvidia drivers
Date: Mon, 08 Oct 2018 13:31:06 +0000
Message-ID: <48047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48047
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Tracking down why my desktop is crashing after upgrade to 18.09. I don't know if this is the actual cause, but it's a fix that applies to the current version of mutter (3.28.3), and is currently absent from the `gnome3.mutter` package.

- upstream bug report: [mutter#223]
- upstream fix: [mutter#172]

[mutter#172]: https://gitlab.gnome.org/GNOME/mutter/merge_requests/172
[mutter#223]: https://gitlab.gnome.org/GNOME/mutter/issues/223

While we're here, are there any other patches that were backported by Ubuntu that are important? https://bugs.launchpad.net/ubuntu/+source/mutter/+bug/1767956/comments/8

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48047
base-commit: e6a33e7697e1bebc9a4d76226f6f635cd370ecdd
