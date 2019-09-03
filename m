From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] django-extensions: 2.1.4 -> 2.2.1
Date: Tue, 03 Sep 2019 12:07:49 +0000
Message-ID: <68004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68004
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates `django-extensions` to version `2.2.1`, which also fixes the pytest5 build failures.

The `pipchecker` tests all try to execute `pip` inside the sandbox with either specific version requirements or a `git+https` repository and are therefore removed because they fail.

`nix-review` shows two failed pkgs that depend on `django-extensions` (`python3.7-django-q-1.0.1` and `python3.7-HyperKitty-1.2.2`). They seem to fail due to pytest5 incompatibility.

###### Motivation for this change

The `django-extensions` build is currently failing.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68004
base-commit: c99529a4b6cc4c09c5e4e4b51185d0521928a117
