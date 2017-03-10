From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: enableACME should turn on SSL
Date: Fri, 10 Mar 2017 14:55:12 +0000
Message-ID: <23713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23713
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, why are you using it?

###### Motivation for this change

Besides the fact that I find it redundant to have to explicitly serve SSL when ACME is enabled (if you're getting an SSL certificate, you presumably want to use it), this should easily resolve #23711, since there won't be an weird configuration with ACME enabled but SSL disabled.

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
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23713
base-commit: 943c4ed72ff85bb9a2610d8909ee68bb0f0d0744
