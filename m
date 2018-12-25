From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Switch default linux package to the new LTS, 4.19
Date: Tue, 25 Dec 2018 19:59:37 +0000
Message-ID: <52863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52863
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Version | Maintainer | Released | Projected EOL
> -- | -- | -- | --
> 4.19 | Greg Kroah-Hartman | 2018-10-22 | Dec, 2020

 * https://www.kernel.org/category/releases.html

#### Motivation for this change

An unwritten rule, but as far as I know, `linuxPackages` always points to the most recent LTS by the time the next NixOS release is made. Let's do this, especially since 4.20 is now released.

This branch also fixes the [two failing modules](https://hydra.nixos.org/jobset/nixos/trunk-combined/jobs-tab?filter=linuxPackages_4_19). As far as **building** is concerned, nothing is broken currently. As far as *testing* and using things built with 4.19, I hope that those using `_latest` and `_testing` got enough testing done that we won't see any issues for most commonly used packages.

An additional motivation is [to ensure `sd_image` won't hold back the channel](https://github.com/NixOS/nixpkgs/pull/52721#issuecomment-449833856) when the latest kernel version is released. This ensures that, at least, the kernel won't be downgraded from the sd image. #52886 makes it use the default kernel and adds a new `sd_image_new_kernel` mirroring the existing `iso_minimal_new_kernel`. (Here it's not aarch64 at fault, but the fact that there's a moving target into the tested path.)

#### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - ⬜ macOS
   - ⬜ other Linux distributions
- ✔️ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ⬜ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ✔️ Tested execution of all binary files (usually in `./result/bin/`)
- ⬜ Determined the impact on package closure size (by running `nix path-info -S` before and after)
- ✔️ Assured whether relevant documentation is up to date
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @NeQuissimus our kernel wizard

cc @vcunat who was involved in the last `linuxPackages` change.

##### `linuxPackages.ena`

cc @edolstra, maintainer of it. Looks fine, but it's a major upgrade which I cannot test.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52863
base-commit: 0c4887c646338ba36335a7e271165313927d38d9
