From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] syncserver: fix dependency conflict with webtest
Date: Sat, 12 Aug 2017 13:00:27 +0000
Message-ID: <28193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28193
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When trying to use `syncserver`, I discovered a conflict between two packages providing `import wsgproxy` (see https://github.com/NixOS/nixpkgs/pull/28188).
The problem comes from the `webtest` dependency of `pyramid_hawkauth`. `webtest` being a testing framework, it should never be in `propagatedBuildInputs`.

###### Things done

I moved the `webtest` dependency of `pyramid_hawkauth` to `buildInputs`. The only packages that depends on this library is `syncserver`, and I have both tested building it and running it in a production context. It seems to work as expected.

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28193
base-commit: a33dfc86f3c63b377951a41efdfea8e1a4d3aafe
