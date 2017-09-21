From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zulu: init 9.0.0.15
Date: Thu, 21 Sep 2017 23:02:43 +0000
Message-ID: <29652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29652
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
JDK 9 release today

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

I threw this into an `sbt` build of mine and everything built fine.

I am unable to test the Darwin version but it should work fine...

Pinging @copumpkin @rbvermaa to try Darwin.
We may also want to point `openjdk` on Darwin at this (Does anybody know why we have two derivations for Zulu 1.8.x - `openjdk-darwin` and `zulu`? Both claim to work on Darwin, only one on Linux...)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29652
base-commit: 56574e608706914f6b78557fc05e4705c7830945
