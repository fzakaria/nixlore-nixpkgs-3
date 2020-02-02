From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zsh-powerlevel10k: 1.0 -> 1.1
Date: Sun, 02 Feb 2020 20:45:42 +0000
Message-ID: <79116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79116
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New upstream release. I've also updated gitstatus to match the version used in this zsh-powerlevel10k version. I'll also add myself as a maintainer for gitstatus.

**Changes since the last release**

    Complete documentation overhaul. Powerlevel10k documentation is no longer embarrassing (still no reference though; coming "soon").
    Worker pool and recursive globber have been rewritten for better performance and simpler code. Performance improvements (large speedup means an improvement in big-O and at least 2x in typical configurations):
        +15% prompt speedup across the board.
        Large prompt speedup for several rarely used prompt segments (disk_usage, ram, etc.).
        Large prompt speedup for a few prompt segments on macOS (battery, swap, etc.).
        Large prompt speedup when many prompt segments are active simultaneously.
        Large prompt speedup when filesystem is slow.
    New prompt segments: nix_shell and timewarrior. Both enabled by default.
    Configuration wizard:
        Many new options for Pure style (color scheme, number of lines, etc.)
        Several new options for 8-color version of Pure style.
        Better support for terminals with less than 256 colors.
        Lean, Classic and Rainbow style configs now have disk_usage and swap prompt segments (disabled by default).
        POWERLEVEL9K_DIR_TRUNCATE_BEFORE_MARKER now contains 'oc'.
    New parameters:
        POWERLEVEL9K_LEGACY_ICON_SPACING=true makes spaces around icons appear just like in powerlevel9k.
        When in a vcs repo, POWERLEVEL9K_DIR_TRUNCATE_BEFORE_MARKER=true removes directory prefix that precedes repo root.
        P9K_KUBECONTEXT_USER can now be used in kubecontext format.
        POWERLEVEL9K_GOENV_SOURCES -- the same as POWERLEVEL9K_RBENV_SOURCES but or go.
        POWERLEVEL9K_TERRAFORM_CLASSES -- the same as POWERLEVEL9K_AWS_CLASSES but for terraform.
    Bug fixes:
        Configuration wizard now correctly follows symlinks when modifying ~/.zshrc and ~/.p10k.zsh.
        ram prompt segment now works on WSL.
        Powerlevel10k now correctly works with zsh-you-should-use in hardcore mode.
        POWERLEVEL9K_PUBLIC_IP_HOST now points to a host that actually works.
        Instant prompt no longer prints nonsensical "entry=" in rare circumstances.
    Misc:
        Config templates no longer work with POWERLEVEL9K_VISUAL_IDENTIFIER='' defined after them.
        Powerlevel10k now detects when Antigen corrupts its source and emits an appropriate error message.
        Command line parser now understands 'tabbed'.
        Remove all references to romkatv/dotfiles-public. Fonts are now hosted in romkatv/powerlevel10k-media together with all images and animations.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

cc @mmlb

---
GitHub: https://github.com/NixOS/nixpkgs/pull/79116
base-commit: b48e761b2cea3a2884073b9a18252e7e98297898
