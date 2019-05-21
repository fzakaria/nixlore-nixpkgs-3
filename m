From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_testing (5.2.0-rc1): fix build, include 'cpio' in nativeBuildInputs
Date: Tue, 21 May 2019 16:58:33 +0000
Message-ID: <61814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61814
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

81d4e65891f92e8e72c244da663c83c1e40dc919 automatically bumped `linux_testing` to 5.2.0-rc1, but the 5.2 merge window included a new feature adding compressed headers for compiled kernels into `/proc/kheaders.tar.xz`

See https://github.com/torvalds/linux/commit/43d8ce9d65a54846d378545770991e65838981e0

This feature requires 'cpio' to now be included in nativeBuildInputs since it's used to construct that archive.

This wasn't caught by Hydra since we turn off build of linuxPackages, but ideally we should at least build the kernel in the future (`linux_testing` itself.)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
- [x] Tested execution (booted)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61814
base-commit: 46056ce4ab4f0e5d76aff26855fd64ec0bed883e
