From: "polyrod" <polyrod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sakura: fixed GLib-GIO-ERROR #21698
Date: Fri, 06 Jan 2017 00:23:14 +0000
Message-ID: <21700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21700
X-GitHub-Login: polyrod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bug Fix for issue; GLib-GIO-ERROR #21698

###### Things done
added wrapper to sakura binary wich sets path to gtk3-gsettings-schemata which provide
colorchooser fontchooser gui descriptions.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21700
base-commit: f8a1e87e074c3d22a53fb7149dbab84a3b95ad41
