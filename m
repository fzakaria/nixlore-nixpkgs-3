From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] display-managers: Fix the xsession parameters
Date: Sun, 23 Apr 2017 03:21:54 +0000
Message-ID: <25138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25138
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the specification: "Quoting must be done by enclosing the argument
between double quotes" [0].

[0]: https://specifications.freedesktop.org/desktop-entry-spec/latest/ar01s06.html

###### Tested with:

- [x] SDDM
- [x] LightDM
- [x] SLiM
- [ ] GDM (**fails to build on master and seems to be broken on 17.03**)
- [ ] auto (**ignores the desktop entry files** (i.e. doesn't provide any parameters to the script))

On `nixos-unstable` (with a VirtualBox VM).

Note: **I've run into some very strange bugs.**
###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25138
base-commit: 5c25c33a05720f6bf947970f142b72e991e05366
