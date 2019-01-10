From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Update noweb (and icon-lang)
Date: Thu, 10 Jan 2019 06:39:07 +0000
Message-ID: <53734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As per [`src/INSTALL`](https://github.com/nrnrnr/noweb/blob/v2_12/src/INSTALL):

> Crucial parts of noweb are written in both Icon and Awk.  You can use
either Icon or Awk, but Icon is better

Most notable (to me, anyway) are the performance increase and the autodefs.

###### Things done

- Update icon-lang
    - Add Darwin support
        - set `name` appropriately in `configurePhase`
        - `meta.platforms`: `linux` -> `linux ++ darwin`
    - Add me as maintainer
    - Support nongraphical build (via `withGraphics=false`)
        - Use the right configure target
        - Don't depend on `libX{11,t}`
- Update noweb
    - `fetchurl` -> `fetchFromGitHub`
    - Update version: 2.11b -> 2.12
    - Configure for use as TeX Live package
    - Tweak quotes and whitespace for safety/consistency/readability
    - Flesh out `meta`
    - Install noweb-mode to `$out/share/emacs/site-lisp`
    - Provide `noweb_awk` and `noweb_icon`, where `noweb` is the latter

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53734
base-commit: 59d52b136b4ac46227ec3313c4466f5b0ac5194e
