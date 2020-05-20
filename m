From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ocamlPackages.curly: init at 2019-11-14
Date: Wed, 20 May 2020 22:06:47 +0000
Message-ID: <88463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88463
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Dependency for [dune-release](https://github.com/ocamllabs/dune-release/) which I am working on packaging. Used a unstable version, since the last release's jbuilder setup seems broken by now and the old API isn't broken.

I decided to patch in a static path to `curl`, since `curly` assumes that it'll find `curl` in `PATH` by default, which is kind of hard to ensure for a library. The static path can still be overridden by the user of the library if they want to, however.

Another solution to the problem could be to not care about it in `curly`, but use `wrapProgram` for all user applications that use `curly` and add `curl` to `PATH` there. I think doing it in `curly` is nicer overall and should ensure that it works out of the box, but let me know what you think!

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88463
base-commit: 8208f85cb4064bb674c1beb0d930ff41e61434f9
