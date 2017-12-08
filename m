From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Erlang cleanup (remove R17, R16 cleanup, updated couchdb to R19)
Date: Fri, 08 Dec 2017 15:45:32 +0000
Message-ID: <32454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32454
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is mostly a followup to #32443.

- While removing `erlangR16` in 2b7204307915c729b999dba2716e31d5b3df98cd the `R16.nix` file remained in the repository. This PR contains a commit that removes the file.
- I switched the last user of `erlangR17` (`couchdb`) to `erlangR19` which is the latest supported version according to the `couchdb` documentation.
- `erlang17` has been removed.
- The `erlang_basho_R16B02` derivation was updated to the latest available version. Since there are users of that package (`riak`, `riak-cc`, …) that is probably appropriate despite it being marked as `insecure`.
  - The `version` attribute of the derivation was updated so that the derived name of the package reflects the used patch version.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - [X] `nixos/tests/couchdb.nix` succeeds
  - [ ] `nixos/tests/riak.nix` failed, also failed on latest unstable channel, 17.09 and 17.03, … see #32453
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32454
base-commit: 0e58684c41bdc7acab4fa9f9015389b55c2d43f5
