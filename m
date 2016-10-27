From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Thu, 27 Oct 2016 20:29:08 +0000
Message-ID: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
## vulkan
- Leftover change by @Ralith from the previous PR (not sure what happened there)
- Search XDG paths for layers/drivers (as suggested by @Ralith)
  - Uses an unfortunately large patch to the loader
  - Need to figure out how to upstream this
- Output validation layers and demos
  - In the future we should probably move headers to .dev, layers to .layers (the layers just need rpath fixes for that)
## amdgpu-pro
- Install icd json to /share/vulkan
- Fixes for linux-4.8 (tested HAWAII on 4.8.3)
  - Pulls shared patches from gentoo vulkan-overlay repository to make that relationship explicit
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

@expipiplus1 @vcunat @Ralith  - Thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19936
base-commit: f9611cefc0a045d4e9a1b2d489e3c703fa70edad
