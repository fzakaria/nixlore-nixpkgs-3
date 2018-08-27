From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opencolorio: use system lcms2 on aarch64
Date: Mon, 27 Aug 2018 20:20:02 +0000
Message-ID: <45682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45682
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of LCMS bundled with opencolorio is too old to build on
aarch64, simply because its config files date from before aarch64
was announced. However, it can use the system lcms2 if it is found.

###### Motivation for this change
OpenColorIO fails to build on AArch64.

###### Things done
* Added cmake flag to disable SSE on non x86 platforms.
* Added cmake flag on arm and aarch64 which in theory forces it to use the system LCMS (In practice, it appears to be defined but unused, but I figured it should be set to the correct value in case it gets fixed in future).
* Added pkgconfig as a native build input and lcms2 as a buildInput on aarch64, so OCIO's cmake config can find this 'system' lcms2 instead of using the bundled one.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @cillianderoiste

---

This will probably trigger rebuilds on i686 and x86_64 too, as I moved cmake and unzip from buildInputs to nativeBuildInputs.
We could probably switch to building against system LCMS on all platforms if we wanted to simplify things by removing all the `optional` bits. However, I haven't tested that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45682
base-commit: 4caab41c1b4b57d9d971a1c1e5c4da35648615d4
