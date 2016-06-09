From: "christopher-l" <christopher-l@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gmsh: init at 2.12.0
Date: Thu, 09 Jun 2016 17:24:10 +0000
Message-ID: <16095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16095
X-GitHub-Login: christopher-l
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This is the first time I submit a new package.

I don't know a lot about the program. Under NixOS I can successfully open the GUI and use it from within an Octave module (`msh`). For the GUI I also did this with `nix-shell -I nixpkgs=. --pure -p gmsh`.

The homepage provides versions for MacOS and Windows, so I set `platforms` to `all`, but I didn't test any of this.

The patch is mainly based on trial-and-error. The original thing would compile, but fail linking because of missing Fortran functions.

I'm also not sure about the position in the hierarchy: For my use case with Octave, it is more of a library, but since it has a GUI, I figured it was an application.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16095
base-commit: 09d63127de6ed74be5947322f8af3b0c8b393374
