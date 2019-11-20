From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] fontconfig: 2.12.6 -> 2.13.92
Date: Wed, 20 Nov 2019 01:48:19 +0000
Message-ID: <73795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73795
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
~This currently fails to build at `postInstall` with~
```
/nix/store/hmqnlh2nvjc4893bxyr0n9i3zyvsh5c3-fontconfig-2.13.92/share/xml/fontconfig/fonts.dtd:127: parser error : xmlParseElementDecl: 'EMPTY', 'ANY' or '(' expected
<!ELEMENT reset-dirs >
                     ^
/nix/store/hmqnlh2nvjc4893bxyr0n9i3zyvsh5c3-fontconfig-2.13.92/share/xml/fontconfig/fonts.dtd:127: parser error : Content error in the external subset
<!ELEMENT reset-dirs >
                     ^
unable to parse /nix/store/hmqnlh2nvjc4893bxyr0n9i3zyvsh5c3-fontconfig-2.13.92/etc/fonts/fonts.conf
```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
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

Closes: https://github.com/NixOS/nixpkgs/issues/73725

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73795
base-commit: a3a40ac7cce002c53a036fcf09cc92970c15b235
