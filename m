From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] kernel: fix cross compilation
Date: Sat, 13 Jan 2018 01:30:34 +0000
Message-ID: <33813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33813
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR contains rebased versions of patches from #30882 to fix Linux kernel cross compilation.

Specifically, this includes:
5c6473c5ff4879711d28243f4be299380ead10fb - kernel: Enable cross compiling
d1ccc5d0b48321498a57bfb372fb782701446ad7 - kernel: Use build kmod
5e917600fc61f996c297aeeeb8a231b75460dfd4 - kernel fixes
e915e4a7d0cd798070b969517310acaaf378bd39 - kernel: Fix cross-compilation

5e917600fc61f996c297aeeeb8a231b75460dfd4 has been squashed into 5c6473c5ff4879711d28243f4be299380ead10fb because the changes are closely related.

There are a few things that I'm not sure about, or didn't seem right to me.

In 5c6473c5ff4879711d28243f4be299380ead10fb, `pkgs/os-specific/linux/kernel/perf.nix` refers to a [patch that no longer exists in master](https://github.com/NixOS/nixpkgs/pull/30882/commits/5c6473c5ff4879711d28243f4be299380ead10fb#diff-ec4e01e2f58d1c9120aad93a3dde92e4R16) and did not exist in the tree that #30882 is based on. It also seems to revert the [fix that was used to replace the patch](https://github.com/NixOS/nixpkgs/pull/30882/commits/5c6473c5ff4879711d28243f4be299380ead10fb#diff-ec4e01e2f58d1c9120aad93a3dde92e4L45). This seems like it could be due to a bad rebase at some point, but I wanted to make sure there wasn't another reason.

I put a few other concerns as comments on the diff.

I have tested cross building 4.14 kernels for `armv7l` and `aarch64`, as well as a native `x86_64` kernel.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33813
base-commit: 5a754e75b4ac35a419a7fdb6d0a535f20f0ffad7
