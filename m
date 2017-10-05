From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] types: remove loeOf
Date: Thu, 05 Oct 2017 19:20:59 +0000
Message-ID: <30135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30135
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`loeOf` isn't used anywhere in nixpkgs and it's broken. In particular it doesn't support element of type X:
```
$ nix-instantiate --eval -E 'with import <nixpkgs/lib>; (evalModules {
  modules = singleton { 
    options.derp = mkOption { 
      type = types.loeOf types.int;
      default = 23;
    };
  };
}).config.derp'
error: The option `derp' does not have a string value, in `<unknown-file>'.
```
The type could probably be fixed by replacing `isString` with `elemType.check`, but then, it's better to have less code, right? :)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30135
base-commit: 9e754a6f86eefe47332031b63eb0088c76f8a985
