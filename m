From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zbar: 0.22 -> 0.23
Date: Wed, 29 May 2019 15:37:40 +0000
Message-ID: <62223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62223
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update zbar to `0.23` and add dbus configuration `org.linuxtv.Zbar.conf` to the closure.
This version adds support for `--nodbus` to avoid errors like `Name Error (Connection ":1.1753" is not allowed to own the service "org.linuxtv.Zbar" due to security policies in the configuration file)` when dbus isn't in `services.dbus.packages`, as it's currently the case.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@delroth @rasendubi
---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62223
base-commit: d9d5c8d7dc75d1a337fb65e92d7f3fc9932b1511
