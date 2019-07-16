From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libglvnd, ocl-icd, vulkan-loader: Remove addOpenGLRunpath where not needed.
Date: Tue, 16 Jul 2019 20:35:38 +0000
Message-ID: <64945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64945
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For APIs that use driver config files, the config files should point to libraries using absolute paths, so `RUNPATH` should be unnecessary. It is still needed for `libGLX` because that does not use config files but the dispatch library receives just a vendor name from the X server.

###### Motivation for this change

Remove unneeded `RUNPATH` from library. See the discussion https://github.com/NixOS/nixpkgs/pull/60985#discussion_r290238476. This is is possible for NVidia after #62870 and #62859 were merged; open-source drivers already use absolute paths.

###### Things done

Tested with drivers:
- `nvidia`, `nvidiaLegacy390`: `glxinfo`, `es2_info`, `vulkaninfo` and `opencl-info` still work, including 32-bit programs on 64-bit system.
- `amdgpu`: `glxinfo`, `es2_info` and `vulkaninfo` still work, including 32-bit programs on 64-bit system (OpenCL does not work anyway).

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64945
base-commit: d7541528a1779500b5684d7d2affe76d2738c6a4
