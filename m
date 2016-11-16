From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] WIP: mesa bleeding edge
Date: Wed, 16 Nov 2016 00:11:43 +0000
Message-ID: <20454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20454
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

@Ralith @vcunat 

This brings in development versions of llvm and mesa, which provides the open source amdgpu vulkan driver, OpenGL 4.5 core context, etc.

* The amount of duplicate code in /llvm/*/ seems excessive.  if I was going to package a new release (e.g. 4.0) I think I'd start by abstracting what I have in svn/).

* I'm not quite sure about the way I exposed multiple versions of mesa.  It's more like openssl than llvm.

My packageOverrides currently looks like this:

```
    packageOverrides = pkgs:
      with pkgs.stdenv.lib; {
      stdenv = pkgs.stdenv // {
        platform = pkgs.stdenv.platform // optionalAttrs (!amdgpu-pro) {
          kernelExtraConfig = "DRM_AMDGPU_CIK y";
        };
      };
      steam = pkgs.steam.override {
        newStdcpp = true;
      };
      mesa_drivers = (pkgs.mesa_13_1_0-git.override {
        enableTextureFloats = true;
      }).drivers;
    };
```

* enable experimental support for certain GPUs (could this be a nixos option?)
* enable the new libc in steam for compatibility with mesa drivers (should this be the default, or enabled when the driver is enabled?)
* select mesa 13.1 driver only, to avoid rebuilding mesa dependencies, which is almost everything.
* enable patent protected floating point textures
  * this probably deserves it's own nixos option and a mention in the manual.  without it, you can only get an opengl 2.1 context.

Interesting glxinfo to prove it's working: 

```
OpenGL renderer string: Gallium 0.4 on AMD HAWAII (DRM 3.3.0 / 4.8.7, LLVM 4.0.0)
OpenGL core profile version string: 4.5 (Core Profile) Mesa 13.1.0-devel
```

Any thoughts?

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20454
base-commit: edd5babb31efec337b756abd5d5de0b7ade89dc2
