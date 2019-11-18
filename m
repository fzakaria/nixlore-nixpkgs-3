From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] darwin.cctools: 895 -> 927.0.2
Date: Mon, 18 Nov 2019 22:55:55 +0000
Message-ID: <73721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73721
X-GitHub-Login: virusdave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the version of `cctools` on darwin.  The older version fails
to work on some modern packages, such as `bazel 1.1`.

###### Motivation for this change
Latest `bazel` package builds, but doesn't work at runtime on darwin, due to this dependency.  When i attempted rerunning the runtime failures using the (newer) system cctools binaries from 927.0.2, they work fine, hence this update PR.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] (*) Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

(*) This command succeeded after the rebase onto `staging`, but i don't believe it did anything interesting.  It certainly didn't build any derivations.

###### Notify maintainers

cc @matthewbauer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73721
base-commit: 6ec5e745dc4f9dc5f321989fef4a5fa66a21c7b2
