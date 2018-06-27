From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Vulkan updates
Date: Wed, 27 Jun 2018 03:57:56 +0000
Message-ID: <42638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42638
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upstream did a lot of great cleanup on the main vulkan packages, factoring them out properly and supporting separate compilation gracefully. shaderc didn't, but I unbroke and updated it anyway to celebrate. I wasn't able to get the tests running--some sort of linker path weirdness--but things seem to otherwise be working.

One slightly weird thing I'm doing here is copying the headers (but no other data) from vulkan-headers into the dev output of vulkan-loader. This maintains backwards compatibility and seems to be consistent with the expectations of the upstream packages, but isn't ideally normalized.

vulkaninfo is now provided by vulkan-tools instead of vulkan-loader.

I don't expect any downstream breakage, but it would probably be prudent to test at least a few dependent packages.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42638
base-commit: 978397d358ba94791bef736f19d3171a13bc03dc
