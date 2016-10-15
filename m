From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/17] Fetch one of
Date: Sat, 15 Oct 2016 16:05:25 +0000
Message-ID: <19582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19582
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

it's currently painful to update sha256s with multi-arch sources (binary packages). With fetchmulti it's possible to do `nix-prefetch-url . -A mypackage.src.all` and get all the hashes out.

This is a continuation of #19540 with more packages converted.

@garbas firefox-bin is the biggest-one left that I could find. It has some heuristic to select the locale which we might consider removing?

@edolstra this PR only introduces the `fetchOneOf` since the previous PR had a bit of a mix of concerns.
###### Things done
- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19582
base-commit: 5a5d051ed0e8fc9247c8d9e0530c46cbf10c1847
