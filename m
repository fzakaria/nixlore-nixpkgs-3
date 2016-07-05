From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] coreutils: don't use shell wrapper for env binary, this breaks shebangs
Date: Tue, 05 Jul 2016 19:02:56 +0000
Message-ID: <16733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16733
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The changes introduced by #16406 caused the `env` executable to break when used in a shebang line. This change makes sure that the `env` executable is always a binary.

Example: script will fail with `./foo: line 2: print: command not found.`

```
#!/nix/store/4g28y97ma9zm431y61b0czf4lrphgh1w-coreutils-8.25/bin/env python
print 'foo'
```
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] ~~Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`~~
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16733
base-commit: 05b3749bb2a8588746a5b13770145d4aea73e51e
