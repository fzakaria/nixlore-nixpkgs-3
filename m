From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xf86videoamdgpu: init at 1.1.0
Date: Sat, 20 Aug 2016 01:47:50 +0000
Message-ID: <17857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17857
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

xf86-video-amdgpu wasn't available, see #17682
###### Things done

Based on ati driver (buildInputs could be wrong?).  Added configureFlags to stop it installing xorg.conf in `pkg-config -sysconfdir xorg-server`.
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Tested with linux-4.7 + DRM_AMDGPU_CIK on an R9 290

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17857
base-commit: 392fb9d092deb7a88d628cb7dfefa21a08a71daf
