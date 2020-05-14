From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] xonotic: split glx, sdl, dedicated, data (#83461)
Date: Thu, 14 May 2020 12:48:15 +0000
Message-ID: <87817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87817
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Cherry picked from `master`. Original PR: #83461. Original description below.

> This has many advantages:
> - Each variant can be installed without pulling in the dependencies of the
>   other variants, which makes it possible to build an SDL variant
>   without X11 dependencies
> - Hydra can now build binaries without downloading 1GB of data, so users
>   do not have to build them on their own machines
> - Users do not have to redownload 1GB of data after each dependency
>   update
>
> Includes the following fixes:
> - Add dependency on libGL for GLX variant as it will fail in some
>   environments otherwise
> - Pass -j and -l to make to enable parallel building
> - Quote homepage URI and use https
> - Add a .desktop file and icons

(cherry picked from commit 90354cd12784d7b48b074ac011a08a1ac00d0309)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87817
base-commit: 6ac7ed80cdc8dd60aaac23f8517cc6bf5cd8726a
