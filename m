From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] qgroundcontrol: 3.3.0 -> 3.5.5, fix build
Date: Fri, 18 Oct 2019 02:22:34 +0000
Message-ID: <71308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71308
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Updates QGroundControl to the latest version and makes it work correctly using the new QT `mkDerivation`.

I removed a lot of dependencies that I could not find any reference to in the code, as well as some that were only required by features which are not enabled by default.

The only issue I know of with this package is that it is unable to detect its version number, so it is shown as "None". This occurs because the build system attempts to extract the version number from git. Even if the `leaveDotGit` parameter is passed to `fetchgit`, the build system ends up extracting one of the tags `fetchgit` creates instead of the correct version number tag.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @therealpxc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71308
base-commit: 5617886b16ccf0b5e9bf6c7f93d79162cc14fad3
