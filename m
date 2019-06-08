From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nvidia-x11: Put absolute library paths into ICD config files.
Date: Sat, 08 Jun 2019 18:38:53 +0000
Message-ID: <62870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62870
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

If absolute library paths are used then use of `RUNPATH` or `LD_LIBRARY_PATH` becomes unnecessary. See the discussion here: https://github.com/NixOS/nixpkgs/pull/60985#discussion_r290238476

This will allow removing `addOpenGLRunpath` from vulkan-loader and similar things.

###### Things done

Checked that with NVidia all of the following still work, including 32-bit program on 64-bit system: `glxinfo`, `glxgears`, `es2_info`, `es2gears`,`vulkan-info`, `opencl-info`.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62870
base-commit: 70de27bbb4758038e5b87f725d964eefda4898e1
