From: "Cireo" <Cireo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] patch-shebangs.sh
Date: Thu, 07 Jul 2016 20:42:46 +0000
Message-ID: <16785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16785
X-GitHub-Login: Cireo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Avoid untidy trailing spaces when using patchShebangs.
This has only been tested locally, I would want to do additional checks before merging.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Prior to this commit, trailing whitespace would be introduced when 
modifying '#!' lines with no arguments.  For example (whitespace added):

```
/nix/store/.../foo: interpreter directive changed 
    from "/bin/bash"
      to "/nix/store/...-bash-4.3-p42/bin/bash  "

/nix/store/.../bar: interpreter directive changed 
    from "/bin/baz wef"
      to "/nix/store/...-baz wef "
```

We add a sed command to strip trailing whitespace, so the above commands
would drop the two spaces after "bash", or the one space after "baz wef".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16785
base-commit: a2ebf45b4708d6103c77734e04d9067e57ea5cd5
