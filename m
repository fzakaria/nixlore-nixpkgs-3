From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.chalice: disable pip version bounds
Date: Sat, 22 Feb 2020 19:18:30 +0000
Message-ID: <80821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80821
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
to fix
```
on2.7/site-packages (from chalice==1.12.0) (7.0)
  ERROR: Could not find a version that satisfies the requirement pip<19.4,>=9 (from chalice==1.12.0) (from versions: none)
  ERROR: No matching distribution found for pip<19.4,>=9 (from chalice==1.12.0)
```
tests get ran, so versioning isn't a major concern

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
[4 built, 2 copied (0.2 MiB), 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/80821
4 package built:
python27Packages.PyLTI python27Packages.chalice python37Packages.chalice python38Packages.chalice
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80821
base-commit: bd91cacadf82b517c082e2a034ca90dd7b9fcd29
