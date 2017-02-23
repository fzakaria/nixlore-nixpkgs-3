From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Initial commit of HaLVM support
Date: Thu, 23 Feb 2017 03:07:35 +0000
Message-ID: <23097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23097
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
To provide Nix users easy access to the Haskell Lightweight Virtual Machine (`HaLVM`).

Still testing, but would like to get the PR review process started anyways. The `HaLVM` additions should be conformant to the existing `GHC` cross-compiler infrastructure.

**Example**: https://gist.github.com/dmjio/d6f18f8c4ac09b00d7df836bbf7f476f

**Todo**:
  - [x] - GMP must be statically linked `pkgs.gmp.override { withStatic = true; }`
  - [x] - Add `haddock`, `hpc`, `hsc2hs` to `/bin`

cc: @peti

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [x] Linux
   - OSX is N/A for `xen`
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23097
base-commit: 8d3c35ad024a7b354ed74916a7a61bde7053c1b6
