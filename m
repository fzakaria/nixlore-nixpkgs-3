From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mediathekview: 9 -> 13.2.1
Date: Sun, 15 Apr 2018 13:20:01 +0000
Message-ID: <38964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38964
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

First, `zdfmediathk` seems to be a duplicate of `mediathekview`, as the upstream project is https://mediathekview.de now. (Not yet removed in this PR).

I got the recent version almost working, but the dependency `OpenJFX` isn't available in nix yet. See issue #16727 for that.

I used the `zdfmediathk` expression as the base for the update as it seemed more complete, but the package name `mediathekview` matches how upstream calls the package.

@chaoflow @flosse: Are you still interested in maintaining MediathekView? Have you tried updating the package recently?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/38964
base-commit: ed1a8277cede1f1b4844e251b9d603f0e0a0e6d5
