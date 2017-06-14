From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Theano cleanup
Date: Wed, 14 Jun 2017 21:09:21 +0000
Message-ID: <26580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The first patch merges the cuda and non-cuda derivations.  This removes a lot of duplication and was mentioned in the original commit 07dcc4f43aeb3703cf55002dc00af89cc3585a69 as something that should be done.

The second patch bakes the build-time compiler into Theano for it to use when it compiles up and loads it EDSL.  Without this, it uses whatever compiler is current in the environment.  This can cause issues, especially in the non-NixOS case where the system compiler is often not a good choice.

I've built and tested this against the 17.03 release.  It wouldn't build against master for me due to issues with the dependencies unreleated to these patches.

###### Things done

- [X] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26580
base-commit: c77e4de58e2a8ec0f2f00766ea48bc0abd5e68ca
