From: "durgaBahadur" <durgaBahadur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] remove pandoc-placetable from broken packages section
Date: Sun, 24 Nov 2019 15:53:21 +0000
Message-ID: <74050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74050
X-GitHub-Login: durgaBahadur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Closes https://github.com/NixOS/nixpkgs/issues/73392

Since @peti applied fix https://github.com/NixOS/cabal2nix/commit/650d5300c6bb5632bbab6fcb2d939fb476e469c5, the build of pandoc-placetable succeeds. However, I had to disable tests for dependency aeson because aeson needs Diff 0.4.0 to do tests whereas nixpkgs delivers Diff 0.3.4.

###### Things done

- remove pandoc-placetable from broken packages section
- disable tests for aeson

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peti @cdepillabout

---
GitHub: https://github.com/NixOS/nixpkgs/pull/74050
base-commit: 3b4637b55ae1f6175c860c6720b477877a3e62ca
