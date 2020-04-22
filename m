From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-containers: add docs about nested containers
Date: Wed, 22 Apr 2020 03:36:24 +0000
Message-ID: <85746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85746
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Recently I started experimenting with our lightweight containers and was very impressed by how well they work. I'm grateful to all who have worked to bring this feature to light.

I was also pleasantly surprised to notice that nested containers work just fine. However, I fell into a small trap, which this pull request hopefully removes by improving the documentation:

By default, support for containers is disabled for machines which are themselves containers to a host. This default is readily apparent from the source (`default = !config.boot.isContainer`) but not from the generated documentation (which simply lists `Default: true`). This pull request adds two short sentences to the documentation, hopefully clarifying the situation.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85746
base-commit: 512a85d334ea20186a1f150df3b4447bd0c3e7fa
