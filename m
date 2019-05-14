From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libxslt: make ID generation deterministic
Date: Tue, 14 May 2019 00:22:11 +0000
Message-ID: <61478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61478
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

ID generation in docbook HTML is non-deterministic [[0]]. This commit
pulls in a patch from Debian's libxslt_1.1.32-2.debian.tar.xz
Also refer to the relevant bugs filed in GNOME [[1]] and Debian [[2]].

This particular change was a result of looking into non-determinism in the `opensc` package's HTML documentation.

I will note there was some concern voiced [[3]] about the quality of the patch.

[0]: https://r13y.com/diff/31b703000e1c2d5a8ef2ef416a450f6e5505baa62ab9d0434fd4d359979562c3-cb7fa3904384d7606b65c421aeb1ab34f97991356c4099571b067586450c0e91.html
[1]: https://bugzilla.gnome.org/show_bug.cgi?id=751621
[2]: https://bugs.debian.org/823857
[3]: https://bugzilla.gnome.org/show_bug.cgi?id=751621#c19

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61478
base-commit: fd32d60169cb9cce6ba6892a149dfc868fd8f61b
