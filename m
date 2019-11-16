From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] unit: 1.12.0 -> 1.13.0
Date: Sat, 16 Nov 2019 10:14:53 +0000
Message-ID: <73491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73491
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update nginx unit to version 1.13.0

Changelog:
 - Feature: basic support for HTTP reverse proxying.
 - Feature: compatibility with Python 3.8.
 - Bugfix: memory leak in Python application processes when the close handler was used.
 - Bugfix: threads in Python applications might not work correctly.
 - Bugfix: Ruby on Rails applications might not work on Ruby 2.6.
 - Bugfix: backtraces for uncaught exceptions in Python 3 might be logged with significant delays.
 - Bugfix: explicit setting a namespaces isolation option to false might have enabled it.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73491
base-commit: 19aa09fbda270c6fbb23e4356a0de9fff774881e
