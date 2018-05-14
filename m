From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fixes grub splashImage documentation + implementation
Date: Mon, 14 May 2018 00:08:15 +0000
Message-ID: <40462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40462
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

> *nixos/grub: Implements use of file format for splashImage.*  
> GRUB 2.0 supports png, jpeg and tga. This will use the image's suffix to
> load the right module.
> As jpeg module is named jpeg, jpg is renamed jpeg.
> If the user uses wrong image suffix for an image, it wouldn't work anyway.
> This will leave up to two additional left-over files in /boot/ if user switches
> through all the supported file formats. The module already left the png
> image if the user disabled the splash image.
> 
> *nixos/grub: Updates `splashImage` description to match reality.*  
> Fixes #4911

This (first) fixes the documentation for the option, adding the details about the file format for grub 2.

Then, this fixes the implementation to make jpg and tga files loadable too. This will *not work with a progressive jpeg*, [this is a known issue](https://savannah.gnu.org/bugs/?48801). This implementation will simply fail without background (grub behaviour) if a progressive jpeg image is used. I don't think (tell me if I'm wrong) that it's the module system's job to check for this.

###### Things done

- ✔️ Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - ✔️ NixOS
   - 🆖 macOS
   - ❌ other Linux distributions
- ❌ Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- ✔️ Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- ✔️ Tested execution of all binary files (usually in `./result/bin/`)
- ✔️ Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I can split the PR if it is wanted, though it will mean the documentation for the option will be slightly wrong until both commits are applied.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40462
base-commit: 09204fe806ffac69c889cbd892187e00afaf6e81
