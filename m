From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cc-wrapper: expand response files
Date: Sun, 30 Oct 2016 15:31:19 +0000
Message-ID: <19998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19998
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Some arguments were not handled by the gcc wrapper when passed in a response file.  When given a response file, gcc will in turn pass a response file to ld containing all arguments, not just the ones from the original reponse file.

I've tested it with quoted strings, escaped quotes, escaped spaces, newlines, etc.  It should interpret things the same as on the command line, but let me know if you can think of anything else I should test.

TODO:
- pack large argument lists in a temporary reponse file?
  - platform specific (e.g. cygwin)?
  - only when a response file is encountered?
- tests
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Fixes #11762

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19998
base-commit: 31f0fdef32f014eee619ce27c0b5f44b255c311f
