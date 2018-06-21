From: "kliu128" <kliu128@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] autokey: init at 0.94.1
Date: Thu, 21 Jun 2018 23:21:30 +0000
Message-ID: <42355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42355
X-GitHub-Login: kliu128
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[AutoKey](https://github.com/autokey/autokey/) is a text expander program written in Python 3, for Linux and X11.

###### Things done

Enough to run the GTK3 UI. The Qt UI is broken upstream due to being outdated and using PyQt4 (I tried, and I couldn't get it to run with NixOS's PyQt4 either). See autokey/autokey#51.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42355
base-commit: 4756e6ff3b80fb21091061148598f27d159e6156
