From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.hakyll: fix build on release-19.09
Date: Thu, 10 Oct 2019 21:58:18 +0000
Message-ID: <70936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70936
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`hakyll` is still broken on `nixos-19.09`, as https://github.com/NixOS/nixpkgs/pull/69095 was not backported.

###### Things done

I removed the outdated patch and also edited `hackage-packages.nix` to bump the package and unbreak it. The update is the same that was applied in https://github.com/NixOS/nixpkgs/commit/0d67be04168552eef267c66f4c41169261fd8feb#diff-e4ed6fefa9564bfd27ee249e42e145e2R104785 to master. I know that I shouldn't edit it on `haskell-updates`, but as this branch won't see an hackage update, I think it's fine?

@GrahamcOfBorg build haskellPackages.hakyll

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/70936
base-commit: a375c4f7dec666994d43de2548c6c2930befe682
