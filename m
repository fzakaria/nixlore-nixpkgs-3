From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitscope: refactored to expose to nixpkgs-lint
Date: Sat, 13 Jan 2018 17:38:25 +0000
Message-ID: <33834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33834
X-GitHub-Login: vidbina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The linter (nixpkgs-lint) was not able to find the bitscope packages
because I forgot to `recurseIntoAttrs` the bitscope suite set. Furthermore, I inherit the
`meta` and `name` attributes from the package builder helper. This fixes
a naming problem since the name of the derivation was formerly set to
the `attrs.toolName` which didn't postfix the version, whereas nix
packages are required to adhere to the `${PACKAGENAME}-${VERSION}`
pattern.

In order to keep the produced FHSEnv binary's name short and sweet and produced it with a versionless name and subsequently merged the versioned-name into the resulting derivation.

Not sure if I'm doing some weird :hankey:... if so, please yell at me so I can fix that and developed a good mental association from preventing me from doing the same in the future :wink:.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33834
base-commit: 5c73ee1a9375d225a66a4fd469fc82e59a2d7414
