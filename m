From: "wanderer" <wanderer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] anytype-cli: 0.4.0 -> 0.5.2
Date: Fri, 06 Nov 2026 13:36:33 +0000
Message-ID: <584013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584013
X-GitHub-Login: wanderer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261106133633.TjOdhbtXrz4NLYfB6L_fqmG1X_YWKVaIoh1oGIdAaCo@z>

Update anytype-cli from 0.4.0 to 0.5.2.

On Darwin, patch the ACL tests to use Apple's chmod from darwin.file_cmds instead of the hardcoded /bin/chmod, so the tests can run in the Nix sandbox instead of being skipped.

Also make the zstd/pkg-config choice explicit for tantivy-go and expose the zstd library to the anytype-cli test runtime.

###### Motivation for this change

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584013
base-commit: 61fa3b3b04a3d1a25e1694d72a8beedf6f9b7148
