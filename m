From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Trying a less disruptive patch for Cuneiform
Date: Sun, 10 Sep 2017 10:48:32 +0000
Message-ID: <29192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29192
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The package pyocr is broken on Hydra.

While investigating this, I ran into the following [discussion](https://github.com/NixOS/nixpkgs/commit/48a941e29faa95e897fda56e55415f9bb57660f3) and [apparent solution on master](https://github.com/NixOS/nixpkgs/commit/491f5be49b9b802962f698fe77835f4647b34b38)

However, the fix was not cherry-picked to the 17.09 branch yet.

The present PR does so; I've tested it by building cuneiform and the pyocr package.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29192
base-commit: ee1aba6ac0f7750bcad2f9b33158565bc05452bd
