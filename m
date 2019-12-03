From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pacman: 5.1.3 -> 5.2.1
Date: Tue, 03 Dec 2019 03:51:27 +0000
Message-ID: <74892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74892
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates pacman to the latest version. `configure.ac` has a problem in the git tarball, causing the following error:
```
./configure: line 14968: syntax error near unexpected token `$file_version,'
./configure: line 14968: `      AX_COMPARE_VERSION($file_version, ge, 5.38, with_file_seccomp=yes)'
```
I switched to using the release tarball used by the official Arch package, which seems to have been fixed. This also eliminates the need for `autoreconfHook`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @mt-caret

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74892
base-commit: f4cb37f38cb14c1d0aae5a1693f028f9509e3288
