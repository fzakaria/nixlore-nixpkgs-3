From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Enable DRM_GMA600 and DRM_GMA3600 support in gma500_gfx kernel module
Date: Thu, 04 Aug 2016 22:39:48 +0000
Message-ID: <17519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17519
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Resolves #14727.

Currently, our kernels are built with `gma500_gfx` module, but it doesn’t support the newer GMA600 and GMA3600 VGA controllers.

On the other hand, these controllers are used in slow netbooks, so recompilation on those is not really… pleasant (12+ hours).

Both Debian and ArchLinux set these options to `y`.

Also: I’ve found mentions of these options already in 3.5, so, probably, no version guard is necessary.
###### Things done
- [x] Tested using sandboxing
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X — n/a
  - [ ] Linux — ?
- [ ] Tested compilation of all pkgs that depend on this change
- [x] Tested execution of all binary files — not really all, but the recompiled kernel works on my mother’s netbook — including the GPU
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md). — I’m not sure how to go about kernel config?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17519
base-commit: 792f96fbc7d792157d14f34694774270420f6265
