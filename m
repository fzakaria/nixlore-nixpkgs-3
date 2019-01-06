From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] (ruby-modules/gem): (refactor)
Date: Sun, 06 Jan 2019 23:07:26 +0000
Message-ID: <53525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53525
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Rubygems with a `git` source use `leaveDotGit` across the board. The upshot is that many unrelated changes to the upstream git repo (even on a gem that is referred to by `ref`) will change the fixed output digest and fail builds.

###### Things done

This PR removes `leaveDotGit` and replaces it with a series of git commands to recreate the git repo locally during build. The reason for this is that many gems use some variation of `git ls-files` rather than specifically enumerating their manifests. This is plainly wrong, but that battle is well lost.

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I have used this branch to build a relatively complicated gemset.nix that includes git gems. Attempts to use `nox-review` exhausted the disk on my laptop.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53525
base-commit: 535a6db25f749f32c524b341f7fbc22cf57de4e1
