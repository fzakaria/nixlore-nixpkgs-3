From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] binutils: backport fix for 'invalid string offset' on arm
Date: Sat, 02 May 2020 04:06:41 +0000
Message-ID: <86525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86525
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes errors during linking:
```
/nix/store/{hash}-binutils-2.31.1/bin/ld: /nix/store/{hash}-glu-9.0.1/lib/libGLU.so: invalid string offset 1353 >= 1011 for section `.strtab'
```
###### Motivation for this change

This error shows up seemingly randomly when reading armv7 .so files with libbfd. In my case it prevents me building kinfocenter due to `ld` failing to read `libGLU.so`.

This will be obsolete when binutils is upgraded (eg, #78197 or  #85951), however it seems there's a lingering issue with `lchmod` that's making this difficult.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/86525
base-commit: 5dbc4f7fda6609d14a871e5dabb4c81c25cc9d91
