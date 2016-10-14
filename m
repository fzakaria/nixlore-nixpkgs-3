From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] fetchdata and fetchmulti
Date: Fri, 14 Oct 2016 09:28:36 +0000
Message-ID: <19540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19540
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Moving the fetch data into pure NIXON code means we can more easily write update scripts. The updating part is still missing though.

The second motivation is that it's currently painful to update sha256s with multi-arch sources (binary packages). With `fetchmulti` it's possible to do `nix-prefetch-url . -A mypackage.src.all` and get all the hashes out.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @garbas @kamilchm @domenkozar

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19540
base-commit: d91365d71407ada863fa0f6d1b2406800b42df43
