From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] git, gitweb: Fix git-instaweb
Date: Sun, 06 Jan 2019 12:03:38 +0000
Message-ID: <53494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53494
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Git’s build system does two things with the `gitwebdir` variable:

1. Puts gitweb there
2. Embeds this path into `git-instaweb`

Before this change `git-instaweb` wouldn’t work as it was looking for gitweb in git’s `share` directory, but it was moved away into a separate output by the nix expression.

This PR sets the `gitwebdir` variable in the Makefile and points it to the `gitweb` output. As a result, a path to this output is now embedded into `git-instaweb`, which will affect the closure size, but, AFAIU, only if `perlSupport` is enabled, so this is probably not a problem? I also had to move the fixups from the `gitweb` expression to `git` itself to make sure that `gitweb.cgi` that is referenced from `git-instaweb` is functional.

Fixes #53491.

@gnidorah @peti @the-kenny @wmertens

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

* I always interrupted the build of `git` as its tests take too long, but I am relatively confident that it works as its tests were running successfully for quite a while.
* `git instaweb` now works
* I have not tried to build `gitweb` (as `git` never finished building), but I don’t think this change could break something in it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53494
base-commit: f4dcb6f03e8215eaf845a7acba77b5197feae4f4
