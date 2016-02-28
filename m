From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] RFC: Style and shellchecks
Date: Sun, 28 Feb 2016 13:37:33 +0000
Message-ID: <13542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13542
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [ ] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- [ ] Built on platform(s): NixOS / OSX / Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Using ShellCheck to make sure all of our bash is escaped properly. Is this something desirable ?

There are a couple of things I see as controversial in these changes:

Use `#!bash` is a hack that lets vim and shellcheck know that we are dealing with a bash dialect. The file itself is not executable because a shebang needs an absolute path (thus /usr/bin/env's existance).

Use `[[ ]]` over the POSIX `[ ]` or `test` syntax. Mainly because it's smarter in regards to escaping and less likely to mis-use.

A new `--unset` option that I bundle with these changes because of the mass-rebuild. 

---

This is not done yet, just seeking for confirmation if this is a good idea or not. Also trying to see if we can agree on a bash style.

/cc @edolstra @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13542
base-commit: eaed5598592ca8ccc05d9f09abcb4a27a06f1fb4
