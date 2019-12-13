From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] swt: 4.5 -> 4.14
Date: Fri, 13 Dec 2019 17:45:40 +0000
Message-ID: <75609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75609
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

swt 4.5 is outdated since 2015 (!). Moreover, it's GTK2 compatibility is with gtk 2.18, meaning running something depending on our swt with gtk 2.24.32 will spit out errors such as:
```
***WARNING: GTK+ version too new (major mismatch)
***WARNING: SWT requires GTK 2.18.0
***WARNING: Detected: 2.24.32
```
See also: https://bugs.eclipse.org/bugs/show_bug.cgi?id=476644

Related PR: https://github.com/NixOS/nixpkgs/pull/59999 .

BTW https://github.com/NixOS/nixpkgs/issues/30826 should be closed.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I've tried switching over to the source tarball upstream provides (see the bottom link [here](http://archive.eclipse.org/eclipse/downloads/drops4/R-4.9-201809060745/)) but the build failed because what's in `src.zip` is completely different then what's in that tarball, download the source table and see for your self.

EDIT:

Maintainers: cc @pSub

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75609
base-commit: fb1bc1b891f5c95b98a333e46b043018ff50d254
