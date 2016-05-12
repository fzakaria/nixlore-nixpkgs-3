From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] scorched3d update and SDL1.2 opengl fix
Date: Thu, 12 May 2016 22:48:46 +0000
Message-ID: <15422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15422
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@a9a94df reverted because it removes OpenGL (GLX) support (it shows up during configure phase as "checking for OpenGL (GLX) support... yes/no"). I actually think this broke other stuff too, if anyone wants to check open issues.

As for scorched3d itself, it seems it was just missing fftw from the build inputs.

maintainers @lovek323 @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15422
base-commit: 21747ef768341b3322c8333f9dafb48961ced63f
