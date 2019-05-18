From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] opensc: fix cross compilation
Date: Sat, 18 May 2019 20:56:56 +0000
Message-ID: <61687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61687
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fix cross compilation for `opensc`:
```
nix build nixpkgs.pkgsCross.aarch64-multiplatform.opensc
```
###### Things done

For `libassuan` use `npth` instead of `pth`.

- `pth` fails to cross-compile atm and the fix seemed to difficult for me.
- `npth` [claims](https://www.gnupg.org/software/npth/index.html) to be compatible with GNU pth.
- The latest [release](https://www.gnu.org/software/pth/) of `pth` is from 2006, while `npth` is from 2018.
- Also `libassuan` as well as `npth` are developed by the GnuPG project, so I think that change would be safe.

Also added myself as maintainer as there was none.

For `opensc`:

- Added myself as maintainer as there was none.
- Move `autoreconfHook` into `nativeBuidInputs`.
- Specify path for `xsltproc`.

The latter fixes the following problem:
```terminal
$ nix build nixpkgs.pkgsCross.aarch64-multiplatform.opensc
error: build of '/nix/store/fgf3blzqa02xhkq0azhrdh7fzzbsk7lp-opensc-0.19.0-aarch64-unknown-linux-gnu.drv' on 'ssh://root@192.168.0.101' failed: builder for '/nix/store/fgf3blzqa02xhkq0azhrdh7fzzbsk7lp-opensc-0.19.0-aarch64-unknown-linux-gnu.drv' failed with exit code 1
builder for '/nix/store/fgf3blzqa02xhkq0azhrdh7fzzbsk7lp-opensc-0.19.0-aarch64-unknown-linux-gnu.drv' failed with exit
code 1; last 10 log lines:
  checking for winscard.h... yes
  checking pcsclite.h usability... yes
  checking pcsclite.h presence... no
  configure: WARNING: pcsclite.h: accepted by the compiler, rejected by the preprocessor!
  configure: WARNING: pcsclite.h: proceeding with the compiler's result
  checking for pcsclite.h... yes
  completion detect
  checking for bash-completion >= 2.0... no
  checking XSLTPROC requirement... configure: error: Missing XSLTPROC
  builder for '/nix/store/fgf3blzqa02xhkq0azhrdh7fzzbsk7lp-opensc-0.19.0-aarch64-unknown-linux-gnu.drv' failed with exit code 1
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/fgf3blzqa02xhkq0azhrdh7fzzbsk7lp-opensc-0.19.0-aarch64-unknown-linux-gnu.drv' failed
```
@GrahamcOfBorg build opensc pkgsCross.aarch64-multiplatform.opensc

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61687
base-commit: 3d26f06a196e8a81cf4df1a9dfeffd834c04af36
