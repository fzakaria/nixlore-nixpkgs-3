From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bs-platform: 6.2.1 -> 7.0.1
Date: Fri, 20 Dec 2019 15:01:05 +0000
Message-ID: <76104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76104
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### [see updates](https://github.com/NixOS/nixpkgs/pull/76104#issuecomment-574331322)

~Introduce `buckeScriptPackages` which makes version 6 still available
via `buckleScriptPackages.bs-platform-6`.
BuckleScript compiler is very picky about versions and performs checks
of versions before compilations therefore it's probably a good idea
to support at least few major versions of compiler.~

### Additional notes (not part of commit message):
- [Anouncment of release](https://reasonml.chat/t/ann-bs-platform-7-0-0-is-released/2056) is few weeks old now.
- I'm trying to follow the naming convetions from package sets I'm most familiar with like `nodePackages`, `haskellPackages` and `elmPackages`.
- ~So far I'm thinking about supporting somewhere around 3 last major releases with one default `bs-platform` which is now the latest.~
- ~Build of 6 and 7 is practically identical - I'm not abstracting this just yet because it might not be future proof.~

### Checklist
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76104
base-commit: eba1f794184f6bc08558a6506ed62eada008f37e
