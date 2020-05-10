From: "FireyFly" <FireyFly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] j: add avxSupport option
Date: Sun, 10 May 2020 21:16:24 +0000
Message-ID: <87546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87546
X-GitHub-Login: FireyFly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds an `avxSupport` option to the J package.  For now I've set this to default to `false` since that matches the behaviour prior to this change, and J does seem like the kind of package where you might want AVX support out of the box.

Personally, I think I'd prefer defaulting to `false` and requiring opt-in for AVX support so that the default build works more widely across machines, but it's not really something I feel strongly about either way.

###### Motivation for this change
Package wouldn't build as-is on non-AVX x86-64 systems.  As is currently, it still doesn't build out of the box, but you can at least straightforwardly set `avxSupport = false` instead of having to override the build step.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87546
base-commit: 8ba41a1e14961fe43523f29b8b39acb569b70e72
