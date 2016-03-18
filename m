From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Ruby modules
Date: Fri, 18 Mar 2016 19:12:52 +0000
Message-ID: <14027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14027
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested using sandboxing (`nix-build --option build-use-chroot true` or [nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

The start of a proper `pkgs/developments/ruby-modules`. What do you think ?

I don't think that all ruby projects should go in there. Only the ones that are specific to ruby development. That way we can keep the `pkgs/development/interpreters/ruby` just about MRI and potentially also allow to use jruby in the future.

Potentially we could also add a `pkgs/top-level/ruby-packages.nix` file that includes all of these dependencies and let `ruby` be overwritten by any of the implementations.

/cc @cstrahan @manveru

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14027
base-commit: 06e4186f4e4ceb624bed7cec4172e7c653ba8a87
