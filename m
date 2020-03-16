From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lib/make-ext4-fs: use mkfs.ext4 instead of cptofs
Date: Mon, 16 Mar 2020 10:07:30 +0000
Message-ID: <82718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82718
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
When building big `sd-image` on `armv7l` cptofs is failing with this error:
```
can't open fsimg /nix/store/aal5c4ia7x587kmy0x9swna8bhqd8g92-ext4-fs.img: Value too large for defined data type
21119 Segmentation fault      cptofs -t ext4 -i $out nix-path-registration /
```
Fix this issue by dropping `cptofs` from script and using `-d` argument of `mkfs.ext4` instead as `lkl` is [not maintained](https://github.com/lkl/linux/issues/477) and takes a very long time to build.

Also make image creation more reproducible.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @samueldr @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82718
base-commit: dc66befad462fc46805b8425426158d3dec02dd7
