From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] guile-opengl: fix dynamic loading of libraries
Date: Fri, 08 May 2020 16:57:26 +0000
Message-ID: <87281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87281
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses the absolute path for libraries when opening them at runtime

https://www.gnu.org/software/guile/manual/html_node/Foreign-Libraries.html#index-dynamic_002dlink

Previously, the libGL, glu and freeglut weren't dependencies, now they are
```
$ nix-store -q --references guile-opengl-new 
/nix/store/d0ahcim3p9dv6b01nnmx5nvx7qggnki3-libGL-1.2.0
/nix/store/cv03ly81aq91d298kjb28ykzm176z3nb-freeglut-3.2.1
/nix/store/h6daxzmqp3q515vy4mxci92y551y5cx1-glu-9.0.1
```
```
$ nix-store -q --references guile-opengl-old 
```
I do wonder if there is a better way we could do this (i.e. doesn't Mac OSX have different file extensions for the libraries)? Perhaps somehow we could make autoconf find the libraries, and use the path it found? (I don't know much about autoconf). But this doesn't actually matter here, as the build platforms are linux only.

Guile-opengl doesn't seem to have any referrers, so I don't think this changes anything. I'm trying to package inspekt3d (https://gitlab.com/kavalogic-inc/inspekt3d/), and spotted this problem.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87281
base-commit: 329aece2d5fa9f3e3dc40eaa8f519fe99b93d71f
