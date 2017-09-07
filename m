From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cc-wrapper: More intelligent sierra hack
Date: Thu, 07 Sep 2017 23:00:03 +0000
Message-ID: <29096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29096
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I made a patch for cctool's ld in order to get it to split out flags for all inputs in a fully-resolved normal form. I use this to avoid trying to `-reexport-l` static libraries. Linking them directly will reexport them just fine.

@TaktInc needs this for 17.03, so I'm starting here and then forward porting to master (and probably `17.09` if all goes well).

The patch itself uses `\0` as a delimiter, but perhaps `expandResponseParams` could be used to parse a more human readable output. I just bring this up if it would help upstream the patch.

N.B. as I mentioned in https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-327551707, if we likewise patch GNU Binutils, we can dramatically simplify ld-wrapper (with and without the sierra hack) by not trying to resolve linker scripts on our own.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC @orivej

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29096
base-commit: df7e518568e37c1c87650e84a4883280876b2b9a
