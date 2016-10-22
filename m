From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openblas: disable some hardening flags
Date: Sat, 22 Oct 2016 18:41:00 +0000
Message-ID: <19781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19781
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I am experiencing random failures in OpenBLAS-based libraries (numerical results which I know to be incorrect). I have ruled out hardware failure as a cause by reproducing on multiple machines with different architectures. I have confirmed that these issues do not occur with OpenBLAS before hardening-by-default features were added to Nixpkgs. I have disabled the hardening features I think are likely to cause problems and that appears to fix the problem. The random nature of the failures makes it difficult to determine a minimal set of flags to disable. OpenBLAS (and indeed, any BLAS) should only be used with trusted code and data, so there should not be any security implications.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] ~~Tested execution of all binary files (usually in `./result/bin/`)~~
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19781
base-commit: a0ac2ae35e45b28fe071300de17e51d0ef610507
