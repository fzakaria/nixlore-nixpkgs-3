From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phoronix-test-suite: add tests
Date: Fri, 06 Dec 2019 20:23:05 +0000
Message-ID: <75117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75117
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Add tests to make reviews easier and the package more stable.

This is my attempt to implement package testing like discussed in https://github.com/NixOS/nixpkgs/issues/73076#issuecomment-552046457.

Please provide feedback!

Some aspects might be controversial like `with phoronix-test-suite;`. It allows to simply use `"${version}"` in the tests, but using `with` was discouraged for some reason.

Also what about naming?

```
  passthru.tests = {
    tests = callPackage ./tests.nix { };
  };
```

tests tests tests don't read nicely. should we call it "simple" or "basic"?

When it is approved i would like to add tests to more packages and document it.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @jtojnar @worldofpeace @Profpatsch @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/75117
base-commit: 963e635dc9381d63fef1ffed36a60d6683534bb8
