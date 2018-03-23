From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vulkan-loader: 1.0.61.1 -> 1.1.70.0
Date: Fri, 23 Mar 2018 04:50:15 +0000
Message-ID: <37684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37684
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lockstep glslang and spirv-tools updates included.

These packages are getting progressively more annoying to manage. I tried to update shaderc while I was at it, but it seems like it requires a *different* set of seemingly arbitrary revisions of `spirv-tools`, so I'm leaving it broken for now. Might be best to give up on reusing the standalone spirv-tools package; it's not like glslang or shaderc make any effort to reuse existing build products anyway.

###### Motivation for this change
This allows development of Vulkan 1.1 applications with Nix.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37684
base-commit: 12d79ca04bcaaf4130a891c02fc661961cbd4742
