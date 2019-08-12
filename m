From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [19.03] terraform: 0.12.3 -> 0.12.6
Date: Mon, 12 Aug 2019 14:21:39 +0000
Message-ID: <66530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66530
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This brings up a lot of bug fixes, most notably for various crashes and `terraform fmt` which was a regression in the ways how code is formatted.

**NOTE** Still not ready for merging, as everything Go related fails to build on Darwin after 3590ff2d4c64711a194e3f18fc5c140e7dfa25df. Working on fixing that.

Fails with:
```
$ nix-build . -A pkgs.terraform_0_12 --argstr system "x86_64-darwin"
...
building '/nix/store/8i66967wln7z6nal6i4npkl4ks901nhv-swift-corefoundation.drv'...
building '/nix/store/gkgyss9s4hkxm3z2aly7mr4cg3jwrxg0-swift-corefoundation-private.drv'...
unpacking sources
unpacking sources
unpacking source archive /nix/store/q19wpy2aylv4a6z5c6p52ih8pi2kcbpq-source
unpacking source archive /nix/store/q19wpy2aylv4a6z5c6p52ih8pi2kcbpq-source
source root is source/CoreFoundation
source root is source/CoreFoundation
patching sources
patching sources
substituteStream(): WARNING: pattern '#if defined(__GNU__) ||' doesn't match anything in file 'Base.subproj/CFAsmMacros.h'
substituteStream(): WARNING: pattern '#if defined(__GNU__) ||' doesn't match anything in file 'Base.subproj/CFAsmMacros.h'
configuring
configuring
/nix/store/3iqn6s3xabswcqirr7302c3kn4dd7q4k-bootstrap-stage1-stdenv-darwin/setup: ../configure: /usr/bin/env: bad interpreter: Operation not permitted
/nix/store/3iqn6s3xabswcqirr7302c3kn4dd7q4k-bootstrap-stage1-stdenv-darwin/setup: ../configure: /usr/bin/env: bad interpreter: Operation not permitted
builder for '/nix/store/gkgyss9s4hkxm3z2aly7mr4cg3jwrxg0-swift-corefoundation-private.drv' failed with exit code 126
builder for '/nix/store/8i66967wln7z6nal6i4npkl4ks901nhv-swift-corefoundation.drv' failed with exit code 126
cannot build derivation '/nix/store/8x0ymrcaiamka8r3gk9l0wlzyx3lycn8-bootstrap-stage2-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qww9pydqjlp47g32bl8hrpgvzphn24p1-bootstrap-stage2-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vr6il6rllr2xg3vws55rnlc0idcrd12h-bootstrap-stage3-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ycx6ynnf1j14vgkac62skb22pd3y0jws-bootstrap-stage3-stdenv-darwin.drv': 1 dependencies couldn't be built
...
```###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66530
base-commit: 81375643d1c198e5fc9d05fe8d7cb6847dc5fdd8
