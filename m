From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] scyther: init at 1.1.3
Date: Sat, 01 Jul 2017 04:37:33 +0000
Message-ID: <27006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27006
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds the [scyther](https://www.cs.ox.ac.uk/people/cas.cremers/scyther/) application, a tool for automatic verification of security protocols. [On GitHub](https://github.com/cascremers/scyther/)

This is the first time I wrote a non-trivial amount of nix code, I tried to structure it well :)

I split the package up into 4 files:
- `sources.nix` contains different versions of the package. The official latest release is 1.1.3, there is also a Compromise-0.9.2 version which has some different performance characteristics which may not everybody want. Then I also included the latest commit from master, as the project [hasn't seen a new release in a while](https://github.com/cascremers/scyther/releases) and there were some bug fixes.
- `cli.nix` contains the 32bit package for building the C part, which generates a single executable, usable by itself.
- `gui.nix` contains the python GUI frontend, which uses the CLI at runtime
- `default.nix` contains the actual package which builds a single environment. Using the `includeGUI` (default `true`) option, one can choose to not to have the GUI, while the `version` option lets you select one of the three above mentioned versions.

This split into multiple derivations is made to reduce build time and output path size.

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27006
base-commit: d3ee993a274e9e33d60d7f789fc40a499858de77
