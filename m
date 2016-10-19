From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.types.loeOf: treat <elem> as [<elem>]
Date: Wed, 19 Oct 2016 00:39:38 +0000
Message-ID: <19670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19670
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Having to check for null element and empty list is error prone.

I think this has the potential to break stuff, but probably only things that miraculously worked..

I wrote this some time ago when #18172 was merged. Of course this would not have prevented #19610 because that specific code uses `either str (listOf str)`..

There are probably places in nixpkgs that could be removed if this is merged (apply functions that do the same at the moment)
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

This makes the usage of loeOf more uniform because it automatically
wraps single elements inside a list so it always returns a list.

The user no longer has to check if a single element or a list with one
element was passed.

This also allows merging multiple definitions when they are not lists:

```
file1: option = "a";
file2: option = [ "b" ];
results in: option = [ "a" "b" ];
```

(previously this was an error)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19670
base-commit: ba42683e9afd8f3195d2c9659bb5f9f368ea0560
