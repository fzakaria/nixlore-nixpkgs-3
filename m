From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] [WIP] Doxygen Docs for Nixpkgs Internals
Date: Sat, 03 Feb 2018 15:37:58 +0000
Message-ID: <34558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34558
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This PR demonstrates a low friction way to autogenerate documentation for Nixpkgs lib functions.
Doxygen does a pretty decent job picking up the correct function name (although it thinks they are variables) under the C++ generator.

[A demo can be seen here.](http://people.tamu.edu/~luke.adams/doxygen-nixpkgs/files.html)

I haven't converted all of strings.nix, but the functions with code-formatted examples have been converted.
https://user-images.githubusercontent.com/3508077/35768845-bcda9500-08c7-11e8-999f-d6aa26da3d93.png

#### TODO
- [ ] Examples
  - [ ] Example header
  - [ ] [Syntax highlighting in examples](https://www.stack.nl/~dimitri/doxygen/manual/commands.html#cmdcode)
- [ ] Investigate alternate docstring generators
  - [ ] Doxygen (javadoc)
  - [ ] Sphinx (reStructuredText)
    * [Add new languages](https://samprocter.com/2014/06/documenting-a-language-using-a-custom-sphinx-domain-and-pygments-lexer/)
        * [Domaintools](https://bitbucket.org/birkenfeld/sphinx-contrib/src/e758073384efd1ed5ed1e6286301b7bef71b27cf/domaintools/?at=default)
  - [ ] [haddock](https://haskell-haddock.readthedocs.io/en/latest/markup.html)
- [ ] Integrate docbook output into Nixpkgs manual
- [ ] Document internal functions
  - [ ] lib
  - [ ] stdenv
  - [ ] shell scripts

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34558
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
