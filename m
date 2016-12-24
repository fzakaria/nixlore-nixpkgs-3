From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] AgdaStdlib: v0.12 -> v0.13
Date: Sat, 24 Dec 2016 21:59:13 +0000
Message-ID: <21396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21396
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Agda will soon be updated to version 2.5.2. This is the version of stdlib to go with it. Other than the timing, this is a standard version bump.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

/cc @peti. Agda is a Haskell package. I'm not familiar with how Haskell packages are put on nixpkgs, but they seem to be tied to LTS Haskell, which doesn't have Agda 2.5.2 yet. When it does, this commit should be applied simultaneously.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21396
base-commit: bdc880e49df1515c92c2c9f4f2600d57ad7d686b
