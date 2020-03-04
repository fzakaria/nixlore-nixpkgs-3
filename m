From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc: Place target system libraries in a separate output
Date: Wed, 04 Mar 2020 11:52:58 +0000
Message-ID: <81716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81716
X-GitHub-Login: eamsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Cross-compiled gcc 9, used in cross-compiling stdenv in `master`, puts target libraries in its `out` output, forcing programs that link against the GCC runtime to depend on the GCC closure.

For armv7l, this results in outputs built with the cross-compiling stdenv depending on the gcc `out` output, which comes to 748 MB not counting its own closure. The actual set of target-system libraries, in ``armv7l-unknown-linux-gnueabihf/lib`, comes to 35MB.

**To Reproduce**
Steps to reproduce the behavior:
1. Build a cross-compiling gcc: `nix-build -A pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc-unwrapped`
2. Investigate `result/<system>/lib` and note libraries for target system are present in that path under the `out` output.
3. Obtain the `lib` output `nix-build -A pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc-unwrapped.lib`
4. Test `.so` files with the `file` utility, note that they are only for the compiler's host platform, not its target platform.
5. Build e.g. `nix` cross-compiled: `nix-build -A pkgsCross.armv7lhf-multiplatform.nix`
6. View the runtime dependency closure sorted by size: `nix-store -qR result | xargs du -d0 -h -c | sort -h`

**Expected behavior**

Cross-compiling GCC should place target system libraries in a separate output, so programs which it dynamically links with those libraries do not pull all of GCC into their runtime closure.

**Additional context**

This is a continuation of the investigation in https://github.com/NixOS/nixpkgs/issues/81153, as to why cross-compiled nix has build-system dependencies in its runtime closure.

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.2, NixOS, 20.03pre-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-19.09.1965.274e095f761"`
 - channels(edward): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc-unwrapped
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81716
