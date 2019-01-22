From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] lua: add withPackages function
Date: Tue, 22 Jan 2019 11:02:53 +0000
Message-ID: <54460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First step towards more automation similar to the haskell backend.
Extracted from https://github.com/NixOS/nixpkgs/pull/33903 to make it easier to review.

###### Motivation for this change

I want to be able to create lua environments with lua.withPackages().

If some things appear awkward, more context at https://github.com/NixOS/nixpkgs/pull/33903 can help or just ask and I will try to answer if I can. I started this 1 year and half ago with no nix knowledge so some things can be improved (I would like to have a lua `lib` component as haskell does, my shell hooks might not be the best) but it kinda works.

Something I did not dare do is merge the three lua 5.1/ lua 5.2 /lua5.3 interpreters into one which would remove some duplication. If I have the greenlight I want to do it.

You can test with sthg like:
`NIX_PATH="nixpkgs=/home/teto/nixpkgs2:$NIX_PATH" nix-shell -p 'lua5_3.withPackages(ps: [ ps.lpeg ps.cqueues ])'`

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54460
base-commit: f2a1a4e93be2d76720a6b96532b5b003cc769312
