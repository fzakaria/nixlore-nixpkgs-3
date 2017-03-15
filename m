From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.zeep: init at 1.1.0
Date: Wed, 15 Mar 2017 20:53:43 +0000
Message-ID: <23934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23934
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Handy library for accessing SOAP services with Python.

Works with both Python 2.7 and 3.5.

###### Tests

Tests won't work under Python 3.5 due to the testtools dependency. Under Python 2.7 some dependencies can be bumped by a few versions to make it install, but then the test runner wasn't finding the tests and it all seemed too hard to bother.

Tested build with
```
nix-shell -E 'with import ./. {}; (pkgs.python35.withPackages (ps: [ps.zeep])).env'
```
and then ran the example from the [home page](http://docs.python-zeep.org/en/master/).

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23934
base-commit: fa65cc067b3bbdf4d4cdfb21f24009c297334b28
