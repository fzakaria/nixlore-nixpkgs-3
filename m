From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mkPythonDerivation: obey a dontWrapPythonPrograms attribute
Date: Fri, 26 May 2017 23:47:27 +0000
Message-ID: <26142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26142
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
85a87f5155f66dbdfcdb9869f4bd4f2a10fe8e2c broke python packages not wanting *all* potential "programs" wrapped with `wrapPythonPrograms` but also not wanting to have to replace/disable the whole `fixupPhase`. Notably django.

I propose borrowing a leaf out of `mkDerivation`'s book and making `mkPythonDerivation` obey a `dontWrapPythonPrograms` flag.

This includes a followup commit adding the flag to django packages to fix them.

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26142
base-commit: 594829ddfcd4b93ebdafc3796936567aa7ad5e9d
