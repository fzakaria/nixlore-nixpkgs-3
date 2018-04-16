From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_gdk=5Fpixbuf:_2.36.7_=E2=86=92_2.36.12?=
Date: Mon, 16 Apr 2018 23:33:15 +0000
Message-ID: <39026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39026
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
[Previous attempt](https://github.com/NixOS/nixpkgs/pull/36312) failed due to `gdk-pixbuf` forcing the use of `shared-mime-info`, which did not work on systems that missed it in their `XDG_DATA_DIRS`. Since there is no way to propagate `s-m-i` from `gdk-pixbuf` to `XDG_DATA_DIRS` of all the depending packages, we are patching the build script not to enable type sniffing. Proper solution would be [hardcoding the `s-m-i` path into glib](https://github.com/NixOS/nixpkgs/pull/36312#issuecomment-370270925).

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Tested [regression case](https://github.com/NixOS/nixpkgs/pull/36312#issuecomment-381775622)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39026
base-commit: 16b45ec3da52bf91dea8821d34882dd3afa8a38b
