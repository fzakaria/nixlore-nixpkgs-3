From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] hqemu: init at 2.5.2
Date: Sun, 15 Dec 2019 19:08:52 +0000
Message-ID: <75705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75705
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
hqemu (http://csl.iis.sinica.edu.tw/hqemu/) is an interesting research project that grafts LLVM on to qemu's TCG binary translation, allowing it to optimize hotspots. I've managed to get some pretty good results from it, tripling execution speeds in some of my tests.

Package is heavily based on the qemu one, with some features removed and disabled for darwin - I get the feeling linux is the only host that has ever seen any attention, and my brief attempts at getting it to build on macos yielded nothing but pain.

Also note it has `knownVulnerabilities` set because it's not as though this is a security-maintained application, so isn't really appropriate for production use.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75705
base-commit: 5425557214cd59a1ddd42a8195b076717802a485
