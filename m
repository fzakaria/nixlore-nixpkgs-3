From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Use attrsOf in place of loaOf when relevant
Date: Wed, 16 Nov 2016 07:45:42 +0000
Message-ID: <20456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20456
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`loaOf` types are problematic. #1800 
This is a first pass to fix the options that was wrongly using `loaOf` in places where `attrsOf` was expected.

This PR content is fairly conservative, fixing `loaOf` options for which the attribute name was explicitly used in the implementation section (so that should have not worked fine when a list was used).

Tested by building the manual.

- acme @fpletz
- logcheck @bluescreen303
- tahoe @MostAwesomeDude
- tinc @wkennington
- znc @schneefux
- zope2 @garbas

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20456
base-commit: d9e63424b7a81966b9fd768c37b928617f3be62f
